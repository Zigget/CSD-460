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

    private ReservationDAO reservationDAO;

    @Override
    public void init() throws ServletException {

        reservationDAO =
                new ReservationDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        UserBean user =
                session == null
                        ? null
                        : (UserBean) session.getAttribute(
                                "loggedInUser");

        if (user == null) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp");

            return;
        }

        System.out.println(
                "Opening Reservation Lookup Page");

        request.getRequestDispatcher(
                "/reservationLookup.jsp")
                .forward(
                        request,
                        response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        UserBean user =
                session == null
                        ? null
                        : (UserBean) session.getAttribute(
                                "loggedInUser");

        if (user == null) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp");

            return;
        }

        try {

            int customerId =
                    user.getCustomerId();

            String reservationIdParam =
                    request.getParameter(
                            "reservationId");

            String email =
                    request.getParameter(
                            "email");

            List<Reservation> reservations =
                    new ArrayList<>();

            if (reservationIdParam != null
                    && !reservationIdParam.trim().isEmpty()) {

                int reservationId =
                        Integer.parseInt(
                                reservationIdParam.trim());

                Reservation reservation =
                        reservationDAO
                                .getReservationByIdAndCustomer(
                                        reservationId,
                                        customerId);

                if (reservation != null) {

                    reservations.add(
                            reservation);
                }
            }
            else if (email != null
                    && !email.trim().isEmpty()) {

                reservations =
                        reservationDAO
                                .findReservationsByEmail(
                                        email.trim());

                List<Reservation> filtered =
                        new ArrayList<>();

                for (Reservation reservation
                        : reservations) {

                    if (reservation.getCustomerId()
                            == customerId) {

                        filtered.add(
                                reservation);
                    }
                }

                reservations = filtered;
            }
            else {

                request.setAttribute(
                        "errorMessage",
                        "Please enter a Reservation ID or Email Address.");
            }

            if (reservations.isEmpty()
                    && request.getAttribute(
                            "errorMessage") == null) {

                request.setAttribute(
                        "errorMessage",
                        "No reservations were found.");
            }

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

            request.setAttribute(
                    "exceptionMessage",
                    e.toString());

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMessage",
                    "Unable to retrieve reservation information.");

            request.setAttribute(
                    "exceptionMessage",
                    e.toString());

            System.out.println(
                    "Reservation Search Error: "
                            + e.getMessage());
        }

        request.getRequestDispatcher(
                "/reservationLookup.jsp")
                .forward(
                        request,
                        response);
    }
}