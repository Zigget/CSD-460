<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Reservations - Moffat Bay Lodge</title>

    <style>

        body{
            font-family:Arial,sans-serif;
            background:#f4f6f9;
            margin:0;
        }

        .container{
            width:90%;
            max-width:1200px;
            margin:30px auto;
        }

        .page-header{
            text-align:center;
            margin-bottom:30px;
        }

        .page-header h1{
            color:#003366;
            margin-bottom:10px;
        }

        .customer-name{
            font-size:18px;
            color:#555;
        }

        .summary{
            text-align:center;
            margin-bottom:25px;
            font-weight:bold;
            color:#006699;
        }

        .home-navigation{
            display:flex;
            justify-content:center;
            margin-top:20px;
        }

        .home-btn{
            display:inline-block;
            background:#003366;
            color:white;
            text-decoration:none;
            padding:12px 28px;
            border-radius:8px;
            font-size:16px;
            font-weight:bold;
            transition:.3s;
        }

        .home-btn:hover{
            background:#005599;
        }

        .message{
            padding:15px;
            border-radius:5px;
            margin-bottom:20px;
        }

        .success{
            background:#d4edda;
            color:#155724;
            border:1px solid #c3e6cb;
        }

        .error{
            background:#f8d7da;
            color:#721c24;
            border:1px solid #f5c6cb;
        }

        .reservation-card{
            background:white;
            padding:25px;
            margin-bottom:20px;
            border-radius:10px;
            box-shadow:0 2px 10px rgba(0,0,0,.1);
        }

        .reservation-header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:20px;
        }

        .confirmation{
            font-size:22px;
            font-weight:bold;
            color:#003366;
        }

        .status{
            padding:6px 12px;
            border-radius:20px;
            color:white;
            font-size:14px;
            font-weight:bold;
        }

        .pending{
            background:#ffc107;
            color:black;
        }

        .confirmed{
            background:#28a745;
        }

        .cancelled{
            background:#dc3545;
        }

        .completed{
            background:#17a2b8;
        }

        .details{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
            gap:15px;
            margin-top:15px;
        }

        .detail-item{
            padding:10px;
            background:#f8f9fa;
            border-radius:5px;
        }

        .label{
            font-weight:bold;
            color:#555;
            margin-bottom:5px;
        }

        .actions{
            margin-top:25px;
        }

        .btn{
            display:inline-block;
            padding:10px 18px;
            text-decoration:none;
            border-radius:5px;
            margin-right:10px;
            color:white;
        }

        .btn-view{
            background:#006699;
        }

        .btn-view:hover{
            background:#004466;
        }

        .btn-cancel{
            background:#dc3545;
        }

        .btn-cancel:hover{
            background:#b52a37;
        }

        .empty{
            background:white;
            text-align:center;
            padding:40px;
            border-radius:10px;
            box-shadow:0 2px 10px rgba(0,0,0,.1);
        }

        footer{
            text-align:center;
            margin-top:40px;
            color:#666;
            padding-bottom:30px;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="page-header">

        <h1>
            My Reservations
        </h1>

        <div class="customer-name">
            Welcome,
            ${customerName}
        </div>

        <div class="summary">
            Reservation Count:
            ${reservationCount}
        </div>

        <div class="home-navigation">

            <a href="${pageContext.request.contextPath}/index.jsp"
               class="home-btn">

                Return Home

            </a>

        </div>

    </div>

    <c:if test="${not empty sessionScope.successMessage}">

        <div class="message success">

            ${sessionScope.successMessage}

        </div>

        <c:remove var="successMessage"
                  scope="session"/>

    </c:if>

    <c:if test="${not empty sessionScope.errorMessage}">

        <div class="message error">

            ${sessionScope.errorMessage}

        </div>

        <c:remove var="errorMessage"
                  scope="session"/>

    </c:if>

    <c:choose>

        <c:when test="${empty reservations}">

            <div class="empty">

                <h2>
                    No Reservations Found
                </h2>

                <p>
                    You do not currently have any reservations.
                </p>

                <br>

                <a href="${pageContext.request.contextPath}/RoomsServlet"
                   class="btn btn-view">

                    Browse Rooms

                </a>

            </div>

        </c:when>

        <c:otherwise>

            <c:forEach var="reservation"
                       items="${reservations}">

                <div class="reservation-card">

                    <div class="reservation-header">

                        <div class="confirmation">

                            MBL-${reservation.reservationId}

                        </div>

                        <div>

                            <c:choose>

                                <c:when test="${reservation.statusId == 1}">
                                    <span class="status pending">
                                        Pending
                                    </span>
                                </c:when>

                                <c:when test="${reservation.statusId == 2}">
                                    <span class="status confirmed">
                                        Confirmed
                                    </span>
                                </c:when>

                                <c:when test="${reservation.statusId == 3}">
                                    <span class="status cancelled">
                                        Cancelled
                                    </span>
                                </c:when>

                                <c:otherwise>
                                    <span class="status completed">
                                        Active
                                    </span>
                                </c:otherwise>

                            </c:choose>

                        </div>

                    </div>

                    <div class="details">

                        <div class="detail-item">
                            <div class="label">Reservation ID</div>
                            <div>${reservation.reservationId}</div>
                        </div>

                        <div class="detail-item">
                            <div class="label">Check-In Date</div>
                            <div>${reservation.checkInDate}</div>
                        </div>

                        <div class="detail-item">
                            <div class="label">Check-Out Date</div>
                            <div>${reservation.checkOutDate}</div>
                        </div>

                        <div class="detail-item">
                            <div class="label">Guests</div>
                            <div>${reservation.guestCount}</div>
                        </div>

                        <div class="detail-item">
                            <div class="label">Total Nights</div>
                            <div>${reservation.totalNights}</div>
                        </div>

                        <div class="detail-item">
                            <div class="label">Total Cost</div>

                            <div>
                                $
                                <fmt:formatNumber
                                        value="${reservation.totalCost}"
                                        minFractionDigits="2"
                                        maxFractionDigits="2"/>
                            </div>

                        </div>

                    </div>

                    <div class="actions">

                        <a href="${pageContext.request.contextPath}/ReservationDetailsServlet?reservationId=${reservation.reservationId}"
                           class="btn btn-view">

                            View Details

                        </a>

                        <c:if test="${reservation.statusId == 1 || reservation.statusId == 2}">

                            <a href="${pageContext.request.contextPath}/CancelReservationServlet?reservationId=${reservation.reservationId}"
                               class="btn btn-cancel"
                               onclick="return confirm('Are you sure you want to cancel this reservation?');">

                                Cancel Reservation

                            </a>

                        </c:if>

                    </div>

                </div>

            </c:forEach>

        </c:otherwise>

    </c:choose>

</div>

<footer>

    <p>
        © 2026 Moffat Bay Lodge | All Rights Reserved
    </p>

</footer>

</body>
</html>