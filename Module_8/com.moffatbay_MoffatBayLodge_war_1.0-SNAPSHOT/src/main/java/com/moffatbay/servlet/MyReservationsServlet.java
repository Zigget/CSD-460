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

        // User must be logged in
        if (session == null) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp");

            return;
        }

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

            System.out.println(
                    "===== MY RESERVATIONS DEBUG =====");

            System.out.println(
                    "User ID: "
                            + user.getUserId());

            System.out.println(
                    "Email: "
                            + user.getEmail());

            List<Reservation> reservations =
                    reservationDAO.getReservationsByCustomerId(
                            user.getUserId());

            if (reservations == null) {

                reservations =
                        new ArrayList<>();
            }

            System.out.println(
                    "Reservation Count: "
                            + reservations.size());

            request.setAttribute(
                    "reservations",
                    reservations);

            request.setAttribute(
                    "reservationCount",
                    reservations.size());

            request.setAttribute(
                    "customerName",
                    user.getFirstName()
                            + " "
                            + user.getLastName());

            // CORRECT JSP PATH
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