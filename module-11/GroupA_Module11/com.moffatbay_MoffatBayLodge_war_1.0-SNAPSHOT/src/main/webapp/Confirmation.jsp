
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Reservation Confirmed - Moffat Bay Lodge</title>

    <style>

        body{
            font-family:Arial,sans-serif;
            margin:0;
            background:#f4f6f9;
        }

        /* Website header */

        .header{
            background:#003366;
            color:white;
            text-align:center;
            padding:30px 20px;
        }

        .header h1{
            margin:0;
        }

        /* Confirmation container */

        .container{
            width:90%;
            max-width:750px;
            margin:40px auto;
        }

        .confirmation-card{
            background:white;
            padding:35px;
            border-radius:15px;
            box-shadow:0 4px 15px rgba(0,0,0,.12);
        }

        /* Success message */

        .success-section{
            text-align:center;
            margin-bottom:30px;
        }

        .success-icon{
            background:#28a745;
            color:white;
            width:75px;
            height:75px;
            border-radius:50%;
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:42px;
            margin:0 auto 20px;
        }

        .success-section h2{
            color:#218838;
            font-size:30px;
        }

        .success-section p{
            color:#555;
            line-height:1.6;
        }

        /* Confirmation number */

        .confirmation-number{
            background:#e8f4fa;
            padding:20px;
            border-radius:10px;
            text-align:center;
            margin-bottom:25px;
        }

        .confirmation-number h3{
            color:#003366;
            margin:0 0 10px;
        }

        .confirmation-number span{
            font-size:28px;
            font-weight:bold;
            color:#006699;
        }

        /* Reservation details */

        .details-title{
            color:#003366;
            margin-bottom:20px;
        }

        .detail-row{
            display:flex;
            justify-content:space-between;
            gap:15px;
            padding:18px 0;
            border-bottom:1px solid #ddd;
        }

        .label{
            font-weight:bold;
            color:#333;
        }

        .value{
            color:#555;
        }

        /* Total cost */

        .total-section{
            display:flex;
            justify-content:space-between;
            align-items:center;
            gap:15px;
            background:#f4f6f9;
            padding:20px;
            margin-top:25px;
            border-radius:10px;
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

        /* Navigation buttons */

        .buttons{
            display:flex;
            justify-content:center;
            flex-wrap:wrap;
            gap:15px;
            margin-top:30px;
        }

        .btn{
            display:inline-block;
            padding:14px 22px;
            color:white;
            text-decoration:none;
            border-radius:6px;
            background:#006699;
            text-align:center;
        }

        .btn:hover{
            background:#004466;
        }

        .btn-reservations{
            background:#28a745;
        }

        .btn-reservations:hover{
            background:#218838;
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

            .confirmation-card{
                padding:20px;
            }

            .success-section h2{
                font-size:24px;
            }

            .header h1{
                font-size:26px;
            }

            .buttons{
                flex-direction:column;
            }

            .total-price{
                font-size:24px;
            }

            .detail-row{
                flex-wrap:wrap;
            }

        }

    </style>

</head>

<body>

<!-- Website header -->

<header class="header">

    <h1>Moffat Bay Lodge</h1>

</header>

<div class="container">

    <div class="confirmation-card">

        <!-- Success message -->

        <div class="success-section">

            <div class="success-icon">

                ✓

            </div>

            <h2>Reservation Confirmed!</h2>

            <p>
                Thank you for choosing Moffat Bay Lodge.
                Your reservation has been successfully completed.
                We look forward to welcoming you!
            </p>

        </div>

        <!-- Confirmation number -->

        <div class="confirmation-number">

            <h3>Confirmation Number</h3>

            <span>MBL-${reservation.reservationId}</span>

        </div>

        <!-- Reservation details -->

        <h3 class="details-title">

            Reservation Details

        </h3>

        <div class="detail-row">

            <span class="label">Check-In:</span>

            <span class="value">
                ${reservation.checkInDate}
            </span>

        </div>

        <div class="detail-row">

            <span class="label">Check-Out:</span>

            <span class="value">
                ${reservation.checkOutDate}
            </span>

        </div>

        <!-- Total cost formatted to two decimal places -->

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

        <!-- Navigation buttons -->

        <div class="buttons">

            <a href="${pageContext.request.contextPath}/index.jsp"
               class="btn">

                Return to Home

            </a>

            <a href="${pageContext.request.contextPath}/MyReservationsServlet"
               class="btn btn-reservations">

                My Reservations

            </a>

        </div>

    </div>

</div>

<footer class="footer">

    <p>© 2026 Moffat Bay Lodge. All Rights Reserved.</p>

</footer>

</body>

</html>
