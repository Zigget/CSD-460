package com.moffatbay.dao;

import com.moffatbay.bean.ExcursionBooking;
import com.moffatbay.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExcursionBookingDAO {

    public boolean bookExcursion(
            ExcursionBooking booking) {

        String sql =
                """
                INSERT INTO excursion_booking
                (
                    reservation_id,
                    attraction_id,
                    excursion_date,
                    guest_count,
                    total_cost,
                    booking_status
                )
                VALUES (?,?,?,?,?,?)
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(
                    1,
                    booking.getReservationId());

            stmt.setInt(
                    2,
                    booking.getAttractionId());

            stmt.setDate(
                    3,
                    Date.valueOf(
                            booking.getExcursionDate()));

            stmt.setInt(
                    4,
                    booking.getGuestCount());

            stmt.setDouble(
                    5,
                    booking.getTotalCost());

            stmt.setString(
                    6,
                    booking.getBookingStatus());

            return stmt.executeUpdate() > 0;

        } catch(Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public ExcursionBooking
    getBookingById(int id) {

        String sql =
                """
                SELECT *
                FROM excursion_booking
                WHERE excursion_booking_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(1,id);

            ResultSet rs =
                    stmt.executeQuery();

            if(rs.next()) {

                return mapBooking(rs);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return null;
    }

    public boolean cancelBooking(
            int bookingId) {

        String sql =
                """
                UPDATE excursion_booking
                SET booking_status='CANCELLED'
                WHERE excursion_booking_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(
                    1,
                    bookingId);

            return stmt.executeUpdate() > 0;

        } catch(Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public List<ExcursionBooking>
    getBookingsByCustomer(
            int customerId) {

        List<ExcursionBooking> bookings =
                new ArrayList<>();

        String sql =
                """
                SELECT eb.*
                FROM excursion_booking eb

                JOIN reservation r
                    ON eb.reservation_id =
                       r.reservation_id

                WHERE r.customer_id=?

                ORDER BY eb.excursion_date DESC
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(1, customerId);

            ResultSet rs =
                    stmt.executeQuery();

            while(rs.next()) {

                bookings.add(
                        mapBooking(rs));
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return bookings;
    }

    private ExcursionBooking
    mapBooking(ResultSet rs)
            throws SQLException {

        ExcursionBooking booking =
                new ExcursionBooking();

        booking.setBookingId(
                rs.getInt(
                        "excursion_booking_id"));

        booking.setReservationId(
                rs.getInt(
                        "reservation_id"));

        booking.setAttractionId(
                rs.getInt(
                        "attraction_id"));

        booking.setExcursionDate(
                rs.getDate(
                        "excursion_date")
                        .toLocalDate());

        booking.setGuestCount(
                rs.getInt(
                        "guest_count"));

        booking.setTotalCost(
                rs.getDouble(
                        "total_cost"));

        booking.setBookingStatus(
                rs.getString(
                        "booking_status"));

        return booking;
    }
}