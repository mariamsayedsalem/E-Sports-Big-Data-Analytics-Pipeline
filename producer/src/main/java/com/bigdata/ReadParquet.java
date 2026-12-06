package com.bigdata;

import java.nio.file.Paths;
import java.sql.*;

public class ReadParquet {
    public static void main(String[] args) throws Exception {
        String file = Paths.get("sample.parquet").toAbsolutePath()
                           .toString().replace("\\", "/");

        try (Connection conn = DriverManager.getConnection("jdbc:duckdb:");
             Statement st = conn.createStatement()) {

            try (ResultSet rs = st.executeQuery(
                    "SELECT COUNT(*) FROM read_parquet('" + file + "')")) {
                rs.next();
                System.out.println("rows: " + rs.getLong(1));
            }

            try (ResultSet rs = st.executeQuery(
                    "SELECT event_type, COUNT(*) AS n FROM read_parquet('" + file
                    + "') GROUP BY 1 ORDER BY n DESC")) {
                while (rs.next()) {
                    System.out.println(rs.getString(1) + " -> " + rs.getLong(2));
                }
            }

            try (ResultSet rs = st.executeQuery(
                    "SELECT round, tick, event_type, player_id, x, y FROM read_parquet('"
                    + file + "') ORDER BY seconds_from_start LIMIT 5")) {
                while (rs.next()) {
                    System.out.println(rs.getInt("round") + " | " + rs.getLong("tick")
                        + " | " + rs.getString("event_type") + " | "
                        + rs.getString("player_id") + " | "
                        + rs.getObject("x") + " | " + rs.getObject("y"));
                }
            }
        }
    }
}