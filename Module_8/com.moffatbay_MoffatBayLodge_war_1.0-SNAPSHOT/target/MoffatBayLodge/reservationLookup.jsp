<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Look Up Reservation</title>
    <link rel="stylesheet" href="css/reservationLookup.css">
</head>
<body>

    <h1>Moffat Bay Lodge</h1>

    <h2>Reservation Lookup</h2>

    <form action="${pageContext.request.contextPath}/SearchReservationServlet"
          method="post">

        <label for="reservationId">Reservation ID:</label>
        <input type="number"
               id="reservationId"
               name="reservationId"
               min="1">

        <p><strong>OR</strong></p>

        <label for="email">Email Address:</label>
        <input type="email"
               id="email"
               name="email">

        <br><br>

        <button type="submit">
            Look Up Reservation
        </button>

    </form>

    <c:if test="${not empty errorMessage}">
        <p style="color:red;">
            ${errorMessage}
        </p>
    </c:if>

    <c:if test="${not empty reservations}">
        <h2>Reservation Summary</h2>

        <c:forEach var="r" items="${reservations}">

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
                    $${r.totalCost}
                </p>

                <hr>

            </div>

        </c:forEach>
    </c:if>

    <br>

    <a href="index.jsp">Return Home</a>

</body>
</html>