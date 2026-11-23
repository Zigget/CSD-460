<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- This can only be reached if user directs to this page before login -->
<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(request.getContextPath() + "/auth/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Reservations - Moffat Bay Lodge</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="container">
<div class="page-header">
    <h1>My Reservations</h1>
</div>

<c:if test="${not empty sessionScope.successMessage}">
    <div class="message success">
        ${sessionScope.successMessage}
    </div>
    <c:remove var="successMessage" scope="session"/>
</c:if>

<c:if test="${not empty sessionScope.errorMessage}">
    <div class="message error">
        ${sessionScope.errorMessage}
    </div>
    <c:remove var="errorMessage" scope="session"/>
</c:if>

<c:choose>
    <c:when test="${empty reservations}">
        <div class="empty">
            <h2>No Reservations Found</h2>
            <p>
                You do not currently have any reservations.
            </p>
            <a href="${pageContext.request.contextPath}/RoomsServlet" class="btn btn-view">
                Browse Rooms
            </a>
        </div>
    </c:when>
    
    <c:otherwise>
        <c:forEach var="reservation" items="${reservations}">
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
                            <c:when test="${reservation.statusId == 4}">
                                <span class="status completed">
                                    Completed
                                </span>
                            </c:when>
                            <c:when test="${reservation.statusId == 5}">
                                <span class="status confirmed">
                                    Checked In
                                </span>
                            </c:when>
                            <c:when test="${reservation.statusId == 6}">
                                <span class="status completed">
                                    Checked Out
                                </span>
                            </c:when>
                            <c:when test="${reservation.statusId == 7}">
                                <span class="status cancelled">
                                    No Show
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="status confirmed">
                                    Active
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="details">
                    <div class="detail-item">
                        <div class="label">
                            Reservation ID
                        </div>
                        <div>
                            ${reservation.reservationId}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="label">
                            Check-In Date
                        </div>
                        <div>
                            ${reservation.checkInDate}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="label">
                            Check-Out Date
                        </div>
                        <div>
                            ${reservation.checkOutDate}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="label">
                            Guests
                        </div>
                        <div>
                            ${reservation.guestCount}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="label">
                            Total Nights
                        </div>
                        <div>
                            ${reservation.totalNights}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="label">
                            Total Cost
                        </div>
                        <div>
                            $<fmt:formatNumber value="${reservation.totalCost}" pattern="#0.00" />
                        </div>
                    </div>
                </div>
                <div class="actions">
                    <a href="${pageContext.request.contextPath}/ReservationDetailsServlet?reservationId=${reservation.reservationId}" class="btn btn-view">
                        View Details
                    </a>
                    <c:if test="${reservation.statusId == 1 || reservation.statusId == 2}">
                        <a href="${pageContext.request.contextPath}/CancelReservationServlet?reservationId=${reservation.reservationId}" class="btn btn-cancel" onclick="return confirm('Are you sure you want to cancel this reservation?');">
                            Cancel Reservation
                        </a>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>
</div>
<jsp:include page="../shared/Footer.jspf" />
</body>
</html>