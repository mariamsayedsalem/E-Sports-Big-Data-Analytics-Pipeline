package com.bigdata;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.apache.kafka.clients.producer.KafkaProducer;
import org.apache.kafka.clients.producer.ProducerConfig;
import org.apache.kafka.clients.producer.ProducerRecord;
import org.apache.kafka.common.serialization.StringSerializer;

import java.nio.file.Paths;
import java.sql.*;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Properties;

public class ReplaySimulator {

    // args: [speed] [limit] [bootstrap|none] [topic] [keyMode: match|round|player]
    public static void main(String[] args) throws Exception {
        double speed = args.length > 0 ? Double.parseDouble(args[0]) : 100.0;
        int limit = args.length > 1 ? Integer.parseInt(args[1]) : 0;        
        String bootstrap = (args.length > 2 && !args[2].equals("none")) ? args[2] : null;
        String topic = args.length > 3 ? args[3] : "match_raw";
        String keyMode = args.length > 4 ? args[4] : "round";

        final KafkaProducer<String, String> producer;
        if (bootstrap != null) {
            Properties p = new Properties();
            p.put(ProducerConfig.BOOTSTRAP_SERVERS_CONFIG, bootstrap);
            p.put(ProducerConfig.KEY_SERIALIZER_CLASS_CONFIG, StringSerializer.class.getName());
            p.put(ProducerConfig.VALUE_SERIALIZER_CLASS_CONFIG, StringSerializer.class.getName());
            p.put(ProducerConfig.ACKS_CONFIG, "all");
            p.put(ProducerConfig.LINGER_MS_CONFIG, 5);
            producer = new KafkaProducer<>(p);
            System.out.println("Sending to Kafka: " + bootstrap + " topic=" + topic
                               + " keyMode=" + keyMode);
        } else {
            producer = null;
            System.out.println("DRY RUN: printing only (no Kafka) | topic=" + topic
                               + " keyMode=" + keyMode);
        }

        String path = args.length > 5 ? args[5] : "../data/sample.parquet";
        if (!java.nio.file.Files.exists(Paths.get(path))
                && java.nio.file.Files.exists(Paths.get("sample.parquet"))) {
            path = "sample.parquet";           
        }
        String file = Paths.get(path).toAbsolutePath().normalize()
                        .toString().replace("\\", "/");
                ObjectMapper mapper = new ObjectMapper();
                String sql = "SELECT * FROM read_parquet('" + file
                        + "') ORDER BY seconds_from_start, tick";

        try (Connection conn = DriverManager.getConnection("jdbc:duckdb:");
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            ResultSetMetaData md = rs.getMetaData();
            int cols = md.getColumnCount();
            double prev = -1;
            int sent = 0;
            long startNs = System.nanoTime();

            while (rs.next()) {
                Map<String, Object> ev = new LinkedHashMap<>();
                for (int i = 1; i <= cols; i++) {
                    Object v = rs.getObject(i);
                    if (v == null) continue;
                    if (v instanceof Double d && (d.isNaN() || d.isInfinite())) continue;
                    if (v instanceof Float f && (f.isNaN() || f.isInfinite())) continue;
                    ev.put(md.getColumnName(i), v);
                }

                double t = ((Number) ev.get("seconds_from_start")).doubleValue();
                if (prev >= 0 && t > prev) {
                    Thread.sleep((long) ((t - prev) / speed * 1000));
                }
                prev = t;

                Object matchId = ev.get("match_id");
                String key = switch (keyMode) {
                    case "round"  -> matchId + ":" + ev.get("round");
                    case "player" -> ev.get("player_id") != null
                                     ? String.valueOf(ev.get("player_id"))
                                     : String.valueOf(matchId);
                    default       -> String.valueOf(matchId);
                };
                String json = mapper.writeValueAsString(ev);

                if (producer == null) {
                    System.out.println(key + " -> " + json);
                } else {
                    producer.send(new ProducerRecord<>(topic, key, json), (meta, ex) -> {
                        if (ex != null) System.err.println("SEND FAILED: " + ex.getMessage());
                    });
                }

                sent++;
                if (limit > 0 && sent >= limit) break;
            }

            if (producer != null) { producer.flush(); producer.close(); }
            double secs = (System.nanoTime() - startNs) / 1e9;
            System.out.printf("DONE: sent %d events in %.1f seconds (speed x%.0f)%n",
                              sent, secs, speed);
        }
    }
}