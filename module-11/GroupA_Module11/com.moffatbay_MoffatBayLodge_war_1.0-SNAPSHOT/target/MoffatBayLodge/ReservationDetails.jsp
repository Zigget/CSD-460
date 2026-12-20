
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Reservation Details | Moffat Bay Lodge</title>

    <style>

        body{
            font-family:Arial,sans-serif;
            background:#f4f6f9;
            margin:0;
        }

        /* Website header */

        .header{
            background:#003366;
            color:white;
            text-align:center;
            padding:25px 20px;
        }

        .header h1{
            margin:0;
        }

        /* Main container */

        .container{
            width:90%;
            max-width:1000px;
            margin:40px auto;
        }

        .card{
            background:white;
            padding:30px;
            border-radius:15px;
            box-shadow:0 4px 15px rgba(0,0,0,.12);
        }

        .page-title{
            text-align:center;
            color:#003366;
            margin-bottom:30px;
        }

        /* Reservation details */

        .detail-row{
            display:flex;
            justify-content:space-between;
            align-items:center;
            gap:15px;
            padding:16px 0;
            border-bottom:1px solid #eee;
        }

        .label{
            font-weight:bold;
            color:#555;
        }

        .value{
            color:#222;
            text-align:right;
        }

        /* Confirmation number */

        .confirmation-box{
            background:#e8f4fa;
            text-align:center;
            padding:20px;
            border-radius:10px;
            margin-bottom:25px;
        }

        .confirmation-box h3{
            color:#003366;
            margin:0 0 10px;
        }

        .confirmation{
            font-size:28px;
            color:#006699;
            font-weight:bold;
        }

        /* Reservation status */

        .status{
            display:inline-block;
            padding:6px 14px;
            border-radius:20px;
            color:white;
            font-weight:bold;
        }

        .confirmed{
            background:#28a745;
        }

        .pending{
            background:#ffc107;
            color:black;
        }

        .cancelled{
            background:#dc3545;
        }

        .checkedin{
            background:#17a2b8;
        }

        .checkedout{
            background:#6c757d;
        }

        .unknown{
            background:#6c757d;
        }

        /* Total reservation cost */

        .total-section{
            display:flex;
            justify-content:space-between;
            align-items:center;
            gap:15px;
            background:#f4f6f9;
            padding:20px;
            border-radius:10px;
            margin-top:25px;
        }

        .total-label{
            font-size:20px;
            font-weight:bold;
            color:#003366;
        }

        .total-price{
            font-size:28px;
            font-weight:bold;
            color:#006699;
        }

        /* Special requests */

        .special-title{
            color:#003366;
            margin-top:30px;
        }

        .special-request{
            background:#f8f9fa;
            padding:15px;
            border-radius:8px;
            margin-top:10px;
            overflow-wrap:anywhere;
        }

        /* Navigation buttons */

        .button-area{
            margin-top:30px;
            display:flex;
            flex-wrap:wrap;
            gap:15px;
        }

        .btn{
            display:inline-block;
            text-decoration:none;
            padding:12px 20px;
            border-radius:6px;
            color:white;
            text-align:center;
        }

        .btn-primary{
            background:#006699;
        }

        .btn-primary:hover{
            background:#004466;
        }

        .btn-danger{
            background:#dc3545;
        }

        .btn-danger:hover{
            background:#b02a37;
        }

        .btn-secondary{
            background:#6c757d;
        }

        .btn-secondary:hover{
            background:#555;
        }

        /* Footer */

        .footer{
            text-align:center;
            background:#003366;
            color:white;
            padding:20px;
            margin-top:40px;
        }

        /* Mobile responsive design */

        @media(max-width:600px){

            .container{
                width:95%;
                margin:20px auto;
            }

            .card{
                padding:20px;
            }

            .header h1{
                font-size:26px;
            }

            .page-title{
                font-size:26px;
            }

            .detail-row{
                flex-wrap:wrap;
            }

            .button-area{
                flex-direction:column;
            }

            .total-price{
                font-size:24px;
            }
        }

    </style>

</head>

<body>

<header class="header">

    <h1>Moffat Bay Lodge</h1>

</header>

<div class="container">

    <div class="card">

        <h1 class="page-title">

            Reservation Details

        </h1>

        <!-- Confirmation number -->

        <div class="confirmation-box">

            <h3>Confirmation Number</h3>

            <span class="confirmation">

                MBL-${reservation.reservationId}

            </span>

        </div>

        <!-- Room information -->

        <div class="detail-row">

            <span class="label">Room ID</span>

            <span class="value">

                ${reservation.roomId}

            </span>

        </div>

        <!-- Check-in date -->

        <div class="detail-row">

            <span class="label">Check-In Date</span>

            <span class="value">

                ${reservation.checkInDate}

            </span>

        </div>

        <!-- Check-out date -->

        <div class="detail-row">

            <span class="label">Check-Out Date</span>

            <span class="value">

                ${reservation.checkOutDate}

            </span>

        </div>

        <!-- Number of guests -->

        <div class="detail-row">

            <span class="label">Number of Guests</span>

            <span class="value">

                ${reservation.guestCount}

            </span>

        </div>

        <!-- Number of nights -->

        <div class="detail-row">

            <span class="label">Number of Nights</span>

            <span class="value">

                ${reservation.totalNights}

            </span>

        </div>

        <!-- Display only the current reservation status -->

        <div class="detail-row">

            <span class="label">Reservation Status</span>

            <span>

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

                        <span class="status checkedin">
                            Checked In
                        </span>

                    </c:when>

                    <c:when test="${reservation.statusId == 4}">

                        <span class="status checkedout">
                            Checked Out
                        </span>

                    </c:when>

                    <c:when test="${reservation.statusId == 5}">

                        <span class="status cancelled">
                            Cancelled
                        </span>

                    </c:when>

                    <c:otherwise>

                        <span class="status unknown">
                            Unknown
                        </span>

                    </c:otherwise>

                </c:choose>

            </span>

        </div>

        <!-- Total cost with two decimal places -->

        <div class="total-section">

            <span class="total-label">

                Total Cost

            </span>

            <span class="total-price">

                $<fmt:formatNumber
                    value="${reservation.totalCost}"
                    minFractionDigits="2"
                    maxFractionDigits="2"/>

            </span>

        </div>

        <!-- Special requests -->

        <h3 class="special-title">

            Special Requests

        </h3>

        <div class="special-request">

            <c:choose>

                <c:when test="${empty reservation.specialRequests}">

                    No special requests submitted.

                </c:when>

                <c:otherwise>

                    <c:out value="${reservation.specialRequests}"/>

                </c:otherwise>

            </c:choose>

        </div>

        <!-- Navigation buttons -->

        <div class="button-area">

            <a href="${pageContext.request.contextPath}/MyReservationsServlet"
               class="btn btn-primary">

                Back to Reservations

            </a>

            <a href="${pageContext.request.contextPath}/index.jsp"
               class="btn btn-secondary">

                Return Home

            </a>

            <c:if test="${reservation.statusId != 5}">

                <a href="${pageContext.request.contextPath}/CancelReservationServlet?reservationId=${reservation.reservationId}"
                   class="btn btn-danger"
                   onclick="return confirm('Are you sure you want to cancel this reservation?');">

                    Cancel Reservation

                </a>

            </c:if>

        </div>

    </div>

</div>

<footer class="footer">

    <p>© 2026 Moffat Bay Lodge. All Rights Reserved.</p>

</footer>

</body>

</html>
