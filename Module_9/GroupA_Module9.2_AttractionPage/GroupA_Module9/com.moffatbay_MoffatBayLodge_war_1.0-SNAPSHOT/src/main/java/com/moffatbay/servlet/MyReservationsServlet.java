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

@WebServlet("/MyReservationsServlet")
public class MyReservationsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ReservationDAO reservationDAO;

    @Override
    public void init() throws ServletException {

        reservationDAO = new ReservationDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        /*
         * No session = not logged in
         */
        if (session == null) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp");

            return;
        }

        /*
         * Authenticated user required
         */
        UserBean user =
                (UserBean) session.getAttribute(
                        "loggedInUser");

        if (user == null) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp");

            return;
        }

        try {

            /*
             * ALWAYS use customerId from session.
             * Never accept customerId from URL/request.
             */
            int customerId =
                    user.getCustomerId();

            System.out.println(
                    "===== MY RESERVATIONS =====");

            System.out.println(
                    "Customer ID: "
                            + customerId);

            /*
             * Only retrieve reservations belonging
             * to this logged-in customer.
             */
            List<Reservation> reservations =
                    reservationDAO.getReservationsByCustomerId(
                            customerId);

            if (reservations == null) {

                reservations =
                        new ArrayList<>();
            }

            request.setAttribute(
                    "reservations",
                    reservations);

            request.setAttribute(
                    "reservationCount",
                    reservations.size());

            request.setAttribute(
                    "customerId",
                    customerId);

            request.setAttribute(
                    "customerName",
                    user.getFirstName()
                            + " "
                            + user.getLastName());

            if (reservations.isEmpty()) {

                request.setAttribute(
                        "message",
                        "No reservations were found for your account.");
            }

            request.getRequestDispatcher(
                    "/MyReservations.jsp")
                    .forward(
                            request,
                            response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMessage",
                    "Unable to retrieve reservations.");

            request.setAttribute(
                    "exceptionMessage",
                    e.toString());

            request.getRequestDispatcher(
                    "/error.jsp")
                    .forward(
                            request,
                            response);
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(
                request,
                response);
    }
}