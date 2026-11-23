<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reservation Details | Moffat Bay Lodge</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="container">

<div class="card">

<h1 class="page-title">
Reservation Details
</h1>

<div class="detail-row">

<span class="label">
Confirmation Number
</span>

<span class="confirmation">
MBL-${reservation.reservationId}
</span>

</div>

<div class="detail-row">

<span class="label">
Reservation ID
</span>

<span class="value">
${reservation.reservationId}
</span>

</div>

<div class="detail-row">

<span class="label">
Customer ID
</span>

<span class="value">
${reservation.customerId}
</span>

</div>

<div class="detail-row">

<span class="label">
Room ID
</span>

<span class="value">
${reservation.roomId}
</span>

</div>

<div class="detail-row">

<span class="label">
Check-In Date
</span>

<span class="value">
${reservation.checkInDate}
</span>

</div>

<div class="detail-row">

<span class="label">
Check-Out Date
</span>

<span class="value">
${reservation.checkOutDate}
</span>

</div>

<div class="detail-row">

<span class="label">
Number of Guests
</span>

<span class="value">
${reservation.guestCount}
</span>

</div>

<div class="detail-row">

<span class="label">
Number of Nights
</span>

<span class="value">
${reservation.totalNights}
</span>

</div>

<div class="detail-row">

<span class="label">
Reservation Status
</span>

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
<span class="status confirmed">
Active
</span>
</c:otherwise>

</c:choose>

</span>

</div>

<div class="detail-row">

<span class="label">
Total Cost
</span>

<span class="value">
$<fmt:formatNumber value="${reservation.totalCost}" pattern="#0.00" />
</span>

</div>

<h3>
Special Requests
</h3>

<div class="special-request">

<c:choose>

<c:when test="${empty reservation.specialRequests}">
No special requests submitted.
</c:when>

<c:otherwise>
${reservation.specialRequests}
</c:otherwise>

</c:choose>

</div>

<div class="button-area">

<a href="${pageContext.request.contextPath}/MyReservationsServlet"
   class="btn btn-secondary">

Back To Reservations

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
<jsp:include page="../shared/Footer.jspf" />
</body>
</html>