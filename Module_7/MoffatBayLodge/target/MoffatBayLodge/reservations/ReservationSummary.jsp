<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.moffatbay.bean.Reservation" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
Reservation reservation = (Reservation) session.getAttribute("reservation");
Integer reservationId = (Integer) session.getAttribute("reservationId");
String confirmationNumber = (String) session.getAttribute("confirmationNumber");

if (reservation == null) {
    response.sendRedirect(request.getContextPath() + "/RoomsServlet");
    return;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reservation Summary</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="container">

<div class="card">

<h1>

Reservation Summary

</h1>

<div class="confirmation">

Confirmation Number:
<%= confirmationNumber %>

</div>

<div class="summary-row">

<span class="label">
Reservation ID
</span>

<span>

<%= reservationId %>

</span>

</div>

<div class="summary-row">

<span class="label">
Room ID
</span>

<span>

<%= reservation.getRoomId() %>

</span>

</div>

<div class="summary-row">

<span class="label">
Check-In Date
</span>

<span>

<%= reservation.getCheckInDate() %>

</span>

</div>

<div class="summary-row">

<span class="label">
Check-Out Date
</span>

<span>

<%= reservation.getCheckOutDate() %>

</span>

</div>

<div class="summary-row">

<span class="label">
Guest Count
</span>

<span>

<%= reservation.getGuestCount() %>

</span>

</div>

<div class="summary-row">

<span class="label">
Total Nights
</span>

<span>

<%= reservation.getTotalNights() %>

</span>

</div>

<div class="summary-row">

<span class="label">
Total Cost
</span>

<span>

$<fmt:formatNumber value="${reservation.totalCost}" pattern="#0.00" />

</span>

</div>

<div class="summary-row">

<span class="label">
Special Requests
</span>

<span>

<%= reservation.getSpecialRequests() == null
        ? "None"
        : reservation.getSpecialRequests() %>

</span>

</div>

<div class="button-row">

<form action="<%=request.getContextPath()%>/reservations/Confirmation.jsp"
      method="get">

    <button type="submit"
            class="btn btn-confirm">

        Confirm Reservation

    </button>

</form>

<form action="<%=request.getContextPath()%>/CancelReservationServlet"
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

</div>
<jsp:include page="../shared/Footer.jspf" />
</body>
</html>