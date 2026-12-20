<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Booking Confirmed
    </title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/booking-success.css">

</head>

<body>

<div class="success-container">

    <div class="success-box">

        <h1>
            Excursion Booking Confirmed
        </h1>

        <p>
            Thank you for booking your excursion with
            Moffat Bay Lodge.
        </p>

        <p>
            Your activity reservation has been successfully recorded.
        </p>

        <div class="button-group">

            <a href="${pageContext.request.contextPath}/attractions"
               class="primary-button">

                Browse More Attractions

            </a>

            <a href="${pageContext.request.contextPath}/dashboard.jsp"
               class="secondary-button">

                Return to Dashboard

            </a>

        </div>

    </div>

</div>

</body>

</html>