package com.moffatbay.servlet;

import com.moffatbay.bean.Reservation;
import com.moffatbay.bean.UserBean;
import com.moffatbay.dao.ReservationDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/SearchReservationServlet")
public class SearchReservationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ReservationDAO reservationDAO =
            new ReservationDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/reservationLookup.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        UserBean user = null;

        if (session != null) {
            user = (UserBean)
                    session.getAttribute("loggedInUser");
        }

        // Get values from the reservation lookup form
        String reservationId =
                request.getParameter("reservationId");

        String email =
                request.getParameter("email");

        List<Reservation> reservations =
                new ArrayList<>();

        try {

            // Search by Reservation ID
            if (reservationId != null
                    && !reservationId.trim().isEmpty()) {

                int id =
                        Integer.parseInt(reservationId.trim());

                Reservation reservation =
                        reservationDAO.getReservationById(id);

                if (reservation != null) {

                    // Logged-in customers can only view
                    // their own reservations
                    if (user != null) {

                        if (reservation.getCustomerId()
                                == user.getUserId()) {

                            reservations.add(reservation);
                        }

                    } else {

                        // Guest lookup
                        reservations.add(reservation);
                    }
                }
            }

            // Search by Email Address
            else if (email != null
                    && !email.trim().isEmpty()) {

                reservations =
                        reservationDAO.findReservationsByEmail(
                                email.trim());

                // Filter reservations for logged-in customers
                if (user != null) {

                    List<Reservation> filteredReservations =
                            new ArrayList<>();

                    for (Reservation reservation
                            : reservations) {

                        if (reservation.getCustomerId()
                                == user.getUserId()) {

                            filteredReservations.add(reservation);
                        }
                    }

                    reservations = filteredReservations;
                }
            }

            // Validate empty search fields
            else {

                request.setAttribute(
                        "errorMessage",
                        "Please enter a Reservation ID or Email Address.");
            }

            // Handle unsuccessful searches
            if (reservations.isEmpty()
                    && request.getAttribute(
                            "errorMessage") == null) {

                request.setAttribute(
                        "errorMessage",
                        "No reservations were found.");
            }

            // Send reservation results to JSP
            request.setAttribute(
                    "reservations",
                    reservations);

            request.setAttribute(
                    "reservationCount",
                    reservations.size());

        } catch (NumberFormatException e) {

            request.setAttribute(
                    "errorMessage",
                    "Reservation ID must be numeric.");

        } catch (Exception e) {

            log("Reservation Lookup Error", e);

            request.setAttribute(
                    "errorMessage",
                    "Unable to retrieve reservation information.");
        }

        request.getRequestDispatcher(
                "/reservationLookup.jsp")
                .forward(request, response);
    }
}