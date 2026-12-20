<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Reservation Lookup | Moffat Bay Lodge</title>

    <style>

        body{
            font-family:Arial,sans-serif;
            margin:0;
            background:#f4f6f9;
        }

        .container{
            width:90%;
            max-width:1000px;
            margin:40px auto;
        }

        .card{
            background:white;
            padding:30px;
            border-radius:10px;
            box-shadow:0 2px 10px rgba(0,0,0,.1);
        }

        h1{
            color:#003366;
            text-align:center;
        }

        h2{
            color:#006699;
        }

        .info-box{
            background:#e7f3fe;
            color:#084298;
            padding:15px;
            border-radius:5px;
            margin-bottom:20px;
        }

        .error-box{
            background:#f8d7da;
            color:#842029;
            padding:15px;
            border-radius:5px;
            margin-bottom:20px;
        }

        label{
            display:block;
            margin-bottom:6px;
            font-weight:bold;
        }

        input{
            width:100%;
            padding:12px;
            border:1px solid #ccc;
            border-radius:5px;
            box-sizing:border-box;
            margin-bottom:15px;
        }

        .button{
            width:100%;
            padding:14px;
            border:none;
            background:#006699;
            color:white;
            border-radius:5px;
            font-size:16px;
            cursor:pointer;
        }

        .button:hover{
            background:#004466;
        }

        .divider{
            text-align:center;
            margin:20px 0;
            font-weight:bold;
            color:#666;
        }

        .reservation-card{
            margin-top:20px;
            padding:20px;
            background:white;
            border-radius:10px;
            box-shadow:0 2px 10px rgba(0,0,0,.1);
        }

        .reservation-card p{
            margin:8px 0;
        }

        .links{
            text-align:center;
            margin-top:25px;
        }

        .links a{
            color:#006699;
            text-decoration:none;
            margin:0 10px;
            font-weight:bold;
        }

        .links a:hover{
            text-decoration:underline;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>
            Moffat Bay Lodge
        </h1>

        <h2>
            Reservation Lookup
        </h2>

        <div class="info-box">

            Search using either your Reservation ID or Email Address.

        </div>

        <c:if test="${not empty errorMessage}">

            <div class="error-box">

                ${errorMessage}

            </div>

        </c:if>

        <form action="${pageContext.request.contextPath}/SearchReservationServlet"
              method="post">

            <label for="reservationId">

                Reservation ID

            </label>

            <input type="number"
                   id="reservationId"
                   name="reservationId"
                   min="1"
                   placeholder="Enter reservation ID">

            <div class="divider">

                OR

            </div>

            <label for="email">

                Email Address

            </label>

            <input type="email"
                   id="email"
                   name="email"
                   placeholder="Enter email address">

            <button type="submit"
                    class="button">

                Look Up Reservation

            </button>

        </form>

    </div>

    <c:if test="${not empty reservations}">

        <h2 style="margin-top:30px;">

            Reservation Summary

        </h2>

        <c:forEach var="r"
                   items="${reservations}">

            <div class="reservation-card">

                <p>
                    <strong>Reservation ID:</strong>
                    ${r.reservationId}
                </p>

                <p>
                    <strong>Room ID:</strong>
                    ${r.roomId}
                </p>

                <p>
                    <strong>Check-In Date:</strong>
                    ${r.checkInDate}
                </p>

                <p>
                    <strong>Check-Out Date:</strong>
                    ${r.checkOutDate}
                </p>

                <p>
                    <strong>Guests:</strong>
                    ${r.guestCount}
                </p>

                <p>
                    <strong>Total Nights:</strong>
                    ${r.totalNights}
                </p>

                <p>
                    <strong>Total Cost:</strong>

                    $
                    <fmt:formatNumber
                            value="${r.totalCost}"
                            minFractionDigits="2"
                            maxFractionDigits="2"/>

                </p>

                <p>
                    <strong>Status ID:</strong>
                    ${r.statusId}
                </p>

            </div>

        </c:forEach>

    </c:if>

    <div class="links">

        <a href="${pageContext.request.contextPath}/index.jsp">

            Return Home

        </a>

        |

        <a href="${pageContext.request.contextPath}/RoomsServlet">

            Browse Rooms

        </a>

    </div>

</div>

</body>
</html>