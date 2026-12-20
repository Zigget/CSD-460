package com.moffatbay.util;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class RoomPriceUpdater {

    private static final BigDecimal INCREASE =
            new BigDecimal("1.05");

    public static void main(String[] args) {

        try (Connection conn = DBConnection.getConnection()) {

            conn.setAutoCommit(false);

            try {

                // Prevent concurrent executions from applying
                // the same price increase simultaneously.
                try (PreparedStatement lock =
                        conn.prepareStatement(
                            "SELECT GET_LOCK('moffatbay_room_price_update', 0)");
                     ResultSet lockResult = lock.executeQuery()) {

                    if (!lockResult.next()
                            || lockResult.getInt(1) != 1) {
                        throw new SQLException(
                                "Could not obtain price update lock.");
                    }
                }

                try {
                    // Confirm the increase has not already been applied.
                    // Create this tracking table once if it does not exist.
                    try (PreparedStatement create =
                            conn.prepareStatement("""
                                CREATE TABLE IF NOT EXISTS price_update_history (
                                    update_key VARCHAR(100) PRIMARY KEY,
                                    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                                )
                                """)) {
                        create.executeUpdate();
                    }

                    String updateKey = "ROOM_PRICE_INCREASE_5_PERCENT_2026";

                    try (PreparedStatement check =
                            conn.prepareStatement("""
                                SELECT update_key
                                FROM price_update_history
                                WHERE update_key = ?
                                """)) {

                        check.setString(1, updateKey);

                        try (ResultSet rs = check.executeQuery()) {

                            if (rs.next()) {
                                System.out.println(
                                        "This 5% increase was already applied.");
                                return;
                            }
                        }
                    }

                    // Display existing prices.
                    System.out.println("CURRENT ROOM PRICES:");

                    displayPrices(conn);

                    // Increase all room-type prices by 5%.
                    String updateSql = """
                        UPDATE room_type
                        SET price_per_night =
                            ROUND(price_per_night * 1.05, 2)
                        """;

                    int updatedRows;

                    try (PreparedStatement update =
                            conn.prepareStatement(updateSql)) {

                        updatedRows = update.executeUpdate();
                    }

                    // Record the successful update.
                    try (PreparedStatement history =
                            conn.prepareStatement("""
                                INSERT INTO price_update_history (update_key)
                                VALUES (?)
                                """)) {

                        history.setString(1, updateKey);
                        history.executeUpdate();
                    }

                    conn.commit();

                    System.out.println();
                    System.out.println("PRICE UPDATE SUCCESSFUL");
                    System.out.println(
                            "Room types updated: " + updatedRows);

                    System.out.println();
                    System.out.println("UPDATED ROOM PRICES:");

                    displayPrices(conn);

                } finally {

                    // Release the MySQL named lock.
                    try (PreparedStatement unlock =
                            conn.prepareStatement(
                                "SELECT RELEASE_LOCK('moffatbay_room_price_update')");
                         ResultSet ignored = unlock.executeQuery()) {

                        // Lock released when the statement executes.
                    }
                }

            } catch (Exception e) {

                conn.rollback();

                System.err.println(
                        "Price update failed: " + e.getMessage());

                e.printStackTrace();
            }

        } catch (Exception e) {

            System.err.println(
                    "Database connection error: " + e.getMessage());

            e.printStackTrace();
        }
    }

    private static void displayPrices(Connection conn)
            throws SQLException {

        String sql = """
            SELECT
                room_type_id,
                room_type_name,
                price_per_night
            FROM room_type
            ORDER BY room_type_id
            """;

        try (PreparedStatement ps =
                conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                int id = rs.getInt("room_type_id");

                String name =
                        rs.getString("room_type_name");

                BigDecimal price =
                        rs.getBigDecimal("price_per_night");

                System.out.printf(
                        "ID: %d | %s | $%.2f%n",
                        id,
                        name,
                        price);
            }
        }
    }
}