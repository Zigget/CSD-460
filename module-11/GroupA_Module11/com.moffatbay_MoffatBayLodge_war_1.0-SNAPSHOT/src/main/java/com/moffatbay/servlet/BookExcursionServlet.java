package com.moffatbay.servlet;

import com.moffatbay.bean.ExcursionBooking;
import com.moffatbay.dao.ExcursionBookingDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/bookExcursion")
public class BookExcursionServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ExcursionBookingDAO dao =
            new ExcursionBookingDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        try {

            ExcursionBooking booking =
                    new ExcursionBooking();

            booking.setReservationId(
                    Integer.parseInt(
                            request.getParameter(
                                    "reservationId")));

            booking.setAttractionId(
                    Integer.parseInt(
                            request.getParameter(
                                    "attractionId")));

            booking.setExcursionDate(
                    LocalDate.parse(
                            request.getParameter(
                                    "excursionDate")));

            booking.setGuestCount(
                    Integer.parseInt(
                            request.getParameter(
                                    "guestCount")));

            booking.setTotalCost(
                    Double.parseDouble(
                            request.getParameter(
                                    "totalCost")));

            booking.setBookingStatus(
                    "CONFIRMED");

            dao.bookExcursion(
                    booking);

            response.sendRedirect(
                    request.getContextPath()
                    + "/booking-success.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/attractions");
        }
    }
}