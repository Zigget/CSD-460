<%@ page contentType="text/html;charset=UTF-8"
         language="java" %>

<%@ page import="com.moffatbay.bean.Reservation" %>
<%@ page import="com.moffatbay.bean.Room" %>
<%@ page import="com.moffatbay.dao.RoomDAO" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.math.RoundingMode" %>

<%
    // =========================================
    // RETRIEVE RESERVATION INFORMATION
    // =========================================

    Reservation reservation =
            (Reservation) session.getAttribute("reservation");

    Integer reservationId =
            (Integer) session.getAttribute("reservationId");

    String confirmationNumber =
            (String) session.getAttribute("confirmationNumber");

    // Redirect if reservation is missing

    if (reservation == null) {

        response.sendRedirect(
                request.getContextPath() + "/RoomsServlet");

        return;
    }

    // =========================================
    // RETRIEVE ROOM INFORMATION
    // =========================================

    String roomTypeName = "Not Available";

    try {

        RoomDAO roomDAO = new RoomDAO();

        Room room = roomDAO.getRoomById(
                reservation.getRoomId());

        if (room != null) {

            roomTypeName = room.getRoomTypeName();
        }

    } catch (Exception e) {

        application.log(
                "Unable to load room information for reservation summary",
                e);
    }

    // =========================================
    // FORMAT TOTAL COST
    // =========================================

    BigDecimal totalCost =
            BigDecimal.valueOf(reservation.getTotalCost())
                    .setScale(2, RoundingMode.HALF_UP);

    String formattedTotal =
            totalCost.toPlainString();

    // =========================================
    // SPECIAL REQUESTS
    // =========================================

    String specialRequests =
            reservation.getSpecialRequests();

    if (specialRequests == null
            || specialRequests.trim().isEmpty()) {

        specialRequests = "None";
    }
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Reservation Summary | Moffat Bay Lodge
    </title>

    <style>

        /* =====================================
           GLOBAL STYLING
        ===================================== */

        :root {
            --navy: #0b2a4a;
            --ocean: #14558a;
            --foam: #e8f2f8;
            --gold: #c9a86a;
            --white: #ffffff;
            --ink: #12263a;
        }

        * {
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: var(--foam);
            color: var(--ink);
            margin: 0;
            line-height: 1.6;
        }

        /* =====================================
           PAGE HEADER
        ===================================== */

        .page-header {
            background-color: var(--navy);
            color: var(--white);
            text-align: center;
            padding: 30px 20px;
        }

        .page-header h1 {
            margin: 0;
            font-size: 2rem;
        }

        .page-header p {
            margin-top: 10px;
            color: #dceaf5;
        }

        /* =====================================
           MAIN CONTAINER
        ===================================== */

        .container {
    *       width: 90%;
            max*width: 900px;
            margin: *0px auto;
        }

        .card*{
            background-color: va*(--white);
            padding: 35*x;
            border-radius: 14px*

            box-shadow:
                0 6px 22px rgba(11, 42, 74, 0.12);
        }

        /* =====================================
           CONFIRMATION NUMBER
        ===================================== */

        .confirmation {
       *    background-color: #e8f5e9;
   *        color: #21613a;

         *  padding: 20px;
            borde*-radius: 10px;

            text-a*ign: center;
            margin-bo*tom: 30px;
        }

        .con*irmation-label {
            font-*ize: 0.95rem;
            font-wei*ht: 600;
        }

        .confirmation-number {
            font-size: 1.5rem;
            font-weight: 700;
            margin-top: 8px;
            overflow-wrap: anywhere;
        }

        /* =====================================
           SECTION HEADINGS
        ===================================== */

        .section-title *
            color: var(--navy);
 *          font-size: 1.3rem;

    *       margin: 30px 0 15px;

     *      padding-bottom: 10px;
      *     border-bottom: 2px solid var(--gold);
        }

        /* =====================================
           SUMMARY ROWS
        ===================================== */

        .summary-row {
    *       display: flex;
            *ustify-content: space-between;
   *        align-items: flex-start;

*           gap: 20px;

           *padding: 14px 0;

            bord*r-bottom: 1px solid #e2e8f0;
     *  }

        .label {
            font-weight: 700;
            color: var(--navy);
        }

        .value {
            text-align: right;
            overflow-wrap: anywhere;
        }

        /* =====================================
           TOTAL COST
        ===================================== */

        .total-row {
        *   background-color: #f1f7fb;

   *        padding: 20px;
           *border-radius: 10px;

            *argin-top: 25px;

            disp*ay: flex;
            justify-cont*nt: space-between;
            ali*n-items: center;

            gap:*20px;
        }

        .total-la*el {
            font-size: 1.2rem*
            font-weight: 700;
   *        color: var(--navy);
      * }

        .total-amount {
      *     font-size: 1.7rem;
            font-weight: 800;
            color: var(--ocean);
        }

        /* =====================================
           BUTTONS
        ===================================== */

        .button-row {
         *  display: flex;
            justi*y-content: center;
            fle*-wrap: wrap;

            gap: 15p*;
            margin-top: 35px;
  *     }

        .button-row form {*            margin: 0;
        }

*       .btn {
            display:*inline-block;

            padding* 13px 25px;

            border: n*ne;
            border-radius: 8px*

            color: var(--white);*
            font-size: 1rem;
    *       font-weight: 600;

        *   text-decoration: none;
        *   cursor: pointer;

            t*ansition: background-color 0.3s ea*e;
        }

        .btn-confirm {
            background-color: #247a48;
        }

        .btn-confirm:hover {
            background-color: #185c35;
        }

        .btn-cancel {
            background-color: #b93232;
        }

        .btn-cancel:hover {
            background-color: #912626;
        }

        /* =====================================
           RETURN HOME
        ===================================== */

        .home-navigation {
            text-align: center;
            margin-top: 25px;
        }

        .home-link {
            color: var(--ocean);
            font-weight: 600;
            text-decoration: none;
        }

        .home-link:hover {
            text-decoration: underline;
        }

        /* =====================================
           MOBILE RESPONSIVENESS
        ===================================== */

        @media (max-width: 600px) {

            .container {
                width: 95%;
                margin: 20px auto;
            }

            .card {
                padding: 20px;
            }

            .summary-row {
                flex-direction: column;
                gap: 5px;
            }

            .value {
                text-align: left;
            }

            .total-row {
                flex-direction: column;
                align-items: flex-start;
            }

            .button-row {
                flex-direction: column;
            }

            .button-row form,
            .btn {
                width: 100%;
            }
        }

    </style>

</head>

<body>

<!-- =====================================
     PAGE HEADER
===================================== -->

<header class="page-header">

    <h1>Reservation Summary</h1>

    <p>
        Review your Moffat Bay Lodge reservation details.
    </p>

</header>


<main class="container">

    <div class="card">

        <!-- =================================
             CONFIRMATION NUMBER
        ================================= -->

        <div class="confirmation">

            <div class="confirmation-label">
                Confirmation Number
            </div>

            <div class="confirmation-number">
                <%= confirmationNumber == null
                        ? "Pending"
                        : confirmationNumber %>
            </div>

        </div>


        <!-- =================================
             RESERVATION INFORMATION
        ================================= -->

        <h2 class="section-title">
            Reservation Information
        </h2>

        <div class="summary-row">

            <span class="label">
                Reservation ID
            </span>

            <span class="value">
                <%= reservationId %>
            </span>

        </div>


        <!-- ROOM NAME -->

        <div class="summary-row">

            <span class="label">
                Room Type
            </span>

            <span class="value">
                <%= roomTypeName %>
            </span>

        </div>


        <!-- ROOM ID -->

        <div class="summary-row">

            <span class="label">
                Room ID
            </span>

            <span class="value">
                <%= reservation.getRoomId() %>
            </span>

        </div>


        <!-- CHECK-IN -->

        <div class="summary-row">

            <span class="label">
                Check-In Date
            </span>

            <span class="value">
                <%= reservation.getCheckInDate() %>
            </span>

        </div>


        <!-- CHECK-OUT -->

        <div class="summary-row">

            <span class="label">
                Check-Out Date
            </span>

            <span class="value">
                <%= reservation.getCheckOutDate() %>
            </span>

        </div>


        <!-- GUEST COUNT -->

        <div class="summary-row">

            <span class="label">
                Number of Guests
            </span>

            <span class="value">
                <%= reservation.getGuestCount() %>
            </span>

        </div>


        <!-- TOTAL NIGHTS -->

        <div class="summary-row">

            <span class="label">
                Total Nights
            </span>

            <span class="value">
                <%= reservation.getTotalNights() %>
            </span>

        </div>


        <!-- =================================
             SPECIAL REQUESTS
        ================================= -->

        <h2 class="section-title">
            Additional Information
        </h2>

        <div class="summary-row">

            <span class="label">
                Special Requests
            </span>

            <span class="value">
                <%= specialRequests %>
            </span>

        </div>


        <!-- =================================
             TOTAL COST
        ================================= -->

        <div class="total-row">

            <span class="total-label">
                Total Reservation Cost
            </span>

            <span class="total-amount">
                $<%= formattedTotal %>
            </span>

        </div>


        <!-- =================================
             CONFIRM AND CANCEL BUTTONS
        ================================= -->

        <div class="button-row">

            <!-- CONFIRM RESERVATION -->

            <form action="<%= request.getContextPath() %>/Confirmation.jsp"
                  method="get">

                <button type="submit"
                        class="btn btn-confirm">

                    Confirm Reservation

                </button>

            </form>


            <!-- CANCEL RESERVATION -->

            <form action="<%= request.getContextPath() %>/CancelReservationServlet"
                  method="post">

                <input type="hidden"
                       name="reservationId"
                       value="<%= reservationId %>">

                <button type="submit"
                        class="btn btn-cancel"
                        onclick="return confirm('Are you sure you want to cancel this reservation?');">

                    Cancel Reservation

                </button>

            </form>

        </div>

    </div>


    <!-- =====================================
         RETURN HOME
    ===================================== -->

    <div class="home-navigation">

        <a href="<%= request.getContextPath() %>/index.jsp"
           class="home-link">

            Return to Home

        </a>

    </div>

</main>

</body>

</html>