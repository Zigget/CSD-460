package com.moffatbay.servlet;

import com.moffatbay.bean.Reservation;
import com.moffatbay.bean.Room;
import com.moffatbay.bean.UserBean;
import com.moffatbay.dao.ReservationDAO;
import com.moffatbay.dao.RoomDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/ReservationServlet")
public class ReservationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ReservationDAO reservationDAO;
    private RoomDAO roomDAO;

    @Override
    public void init() throws ServletException {

        reservationDAO = new ReservationDAO();
        roomDAO = new RoomDAO();
    }

    private void returnToReservationPage(
            HttpServletRequest request,
            HttpServletResponse response,
            int roomId,
            String errorMessage)
            throws Exception {

        Room room =
                roomDAO.getRoomById(
                        roomId);

        request.setAttribute(
                "room",
                room);

        request.setAttribute(
                "errorMessage",
                errorMessage);

        request.getRequestDispatcher(
                "/Reservation.jsp")
                .forward(
                        request,
                        response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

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

            String roomIdStr =
                    request.getParameter(
                            "roomId");

            String checkInStr =
                    request.getParameter(
                            "checkIn");

            String checkOutStr =
                    request.getParameter(
                            "checkOut");

            String guestCountStr =
                    request.getParameter(
                            "guestCount");

            String specialRequests =
                    request.getParameter(
                            "specialRequests");

            if (roomIdStr == null
                    || roomIdStr.isBlank()) {

                request.setAttribute(
                        "errorMessage",
                        "Room information is missing.");

                request.getRequestDispatcher(
                        "/error.jsp")
                        .forward(
                                request,
                                response);

                return;
            }

            int roomId =
                    Integer.parseInt(
                            roomIdStr);

            if (checkInStr == null
                    || checkOutStr == null
                    || checkInStr.isBlank()
                    || checkOutStr.isBlank()) {

                returnToReservationPage(
                        request,
                        response,
                        roomId,
                        "Please select both check-in and check-out dates.");

                return;
            }

            LocalDate checkIn =
                    LocalDate.parse(
                            checkInStr);

            LocalDate checkOut =
                    LocalDate.parse(
                            checkOutStr);

            /*
             * Prevent past reservations
             */
            LocalDate today =
                    LocalDate.now();

            if (checkIn.isBefore(today)) {

                returnToReservationPage(
                        request,
                        response,
                        roomId,
                        "Check-in date cannot be in the past.");

                return;
            }

            long totalNights =
                    ChronoUnit.DAYS.between(
                            checkIn,
                            checkOut);

            if (totalNights <= 0) {

                returnToReservationPage(
                        request,
                        response,
                        roomId,
                        "Check-out date must be after check-in date.");

                return;
            }

            Room room =
                    roomDAO.getRoomById(
                            roomId);

            if (room == null) {

                request.setAttribute(
                        "errorMessage",
                        "Room not found.");

                request.getRequestDispatcher(
                        "/error.jsp")
                        .forward(
                                request,
                                response);

                return;
            }

            /*
             * Prevent overlapping reservations
             */
            boolean roomAvailable =
                    reservationDAO.isRoomAvailable(
                            roomId,
                            checkIn,
                            checkOut);

            if (!roomAvailable) {

                returnToReservationPage(
                        request,
                        response,
                        roomId,
                        "Sorry, this room is already reserved during the selected dates.");

                return;
            }

            int guestCount = 1;

            if (guestCountStr != null
                    && !guestCountStr.isBlank()) {

                guestCount =
                        Integer.parseInt(
                                guestCountStr);
            }

            /*
             * Calculate total cost securely
             */
            double totalCost =
                    room.getPricePerNight()
                    * totalNights;

            Reservation reservation =
                    new Reservation();

            reservation.setCustomerId(
                    user.getUserId());

            reservation.setRoomId(
                    roomId);

            reservation.setStatusId(1);

            reservation.setCheckInDate(
                    checkIn);

            reservation.setCheckOutDate(
                    checkOut);

            reservation.setGuestCount(
                    guestCount);

            reservation.setTotalNights(
                    (int) totalNights);

            reservation.setTotalCost(
                    totalCost);

            reservation.setSpecialRequests(
                    specialRequests);

            int reservationId =
                    reservationDAO.createReservation(
                            reservation);

            if (reservationId <= 0) {

                returnToReservationPage(
                        request,
                        response,
                        roomId,
                        "Unable to create reservation.");

                return;
            }

            reservation.setReservationId(
                    reservationId);

            String confirmationNumber =
                    "MBL-"
                    + String.format(
                            "%06d",
                            reservationId);

            session.setAttribute(
                    "reservation",
                    reservation);

            session.setAttribute(
                    "reservationId",
                    reservationId);

            session.setAttribute(
                    "confirmationNumber",
                    confirmationNumber);

            response.sendRedirect(
                    request.getContextPath()
                            + "/ReservationSummary.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                    "errorMessage",
                    "Reservation failed: "
                            + e.getMessage());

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
                        + "/RoomsServlet");
    }
}