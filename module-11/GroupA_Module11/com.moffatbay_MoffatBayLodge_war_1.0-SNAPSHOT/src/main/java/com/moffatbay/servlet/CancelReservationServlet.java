package com.moffatbay.servlet;

import com.moffatbay.bean.UserBean;
import com.moffatbay.bean.Reservation;
import com.moffatbay.dao.ReservationDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/CancelReservationServlet")
public class CancelReservationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ReservationDAO reservationDAO;

    @Override
    public void init() throws ServletException {

        reservationDAO = new ReservationDAO();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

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

            String reservationIdParam =
                    request.getParameter(
                            "reservationId");

            if (reservationIdParam == null
                    || reservationIdParam.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                                + "/MyReservationsServlet");

                return;
            }

            int reservationId =
                    Integer.parseInt(
                            reservationIdParam);

            int customerId =
                    user.getCustomerId();

            Reservation reservation =
                    reservationDAO
                            .getReservationByIdAndCustomer(
                                    reservationId,
                                    customerId);

            if (reservation == null) {

                request.setAttribute(
                        "errorMessage",
                        "Reservation not found or access denied.");

                request.getRequestDispatcher(
                        "/error.jsp")
                        .forward(
                                request,
                                response);

                return;
            }

            boolean cancelled =
                    reservationDAO
                            .cancelReservation(
                                    reservationId,
                                    customerId);

            if (cancelled) {

                session.setAttribute(
                        "successMessage",
                        "Reservation cancelled successfully.");

            } else {

                session.setAttribute(
                        "errorMessage",
                        "Unable to cancel reservation.");
            }

            response.sendRedirect(
                    request.getContextPath()
                            + "/MyReservationsServlet");

        } catch (NumberFormatException e) {

            request.setAttribute(
                    "errorMessage",
                    "Invalid reservation ID.");

            request.getRequestDispatcher(
                    "/error.jsp")
                    .forward(
                            request,
                            response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMessage",
                    "Unable to cancel reservation.");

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
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath()
                        + "/MyReservationsServlet");
    }
}