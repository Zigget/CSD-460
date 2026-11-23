<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Rooms & Suites | Moffat Bay Lodge</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="hero-card">

    <h1>Moffat Bay Lodge</h1>
    <p>Luxury waterfront accommodations designed for relaxation and comfort.</p>
    <h3>Find Your Perfect Stay</h3>
    <p>Search room availability and make a reservation.</p>

    <a href="${pageContext.request.contextPath}/rooms/SearchRooms.jsp" class="search-link">
        Search Available Rooms
    </a>
</div>

<div class="container">
    <h2 class="section-title">
        Rooms & Suites
    </h2>
    <c:choose>
        <c:when test="${empty rooms}">
            <div class="message">
                <h3>No Rooms Available</h3>
                <p>Please check back later.</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="room" items="${rooms}">
                <div class="room-card">
                    <img src="${pageContext.request.contextPath}/${room.imageUrl}"
                         alt="${room.roomTypeName}"
                         class="room-image">
                    <div class="room-details">
                        <h2 class="room-title">
                            ${room.roomTypeName}
                        </h2>
                        <p>
                            ${room.description}
                        </p>
                        <ul class="features">
                            <li>
                                Guests:
                                ${room.maxGuests}
                            </li>
                            <li>
                                View:
                                ${room.viewType}
                            </li>
                            <li>
                                Room #:
                                ${room.roomNumber}
                            </li>
                            <li>✓ Complimentary Wi‑Fi</li>
                            <li>✓ Smart TV</li>
                            <li>✓ Premium Bedding</li>
                            <li>✓ Coffee Maker</li>
                            <li>✓ Air Conditioning</li>
                            <li>✓ Mini Refrigerator</li>
                        </ul>

                        <div class="price">
                            $<fmt:formatNumber value="${room.pricePerNight}" pattern="#0.00" />
                            <small>per night</small>
                        </div>

                        <div class="buttons">
                            <a href="${pageContext.request.contextPath}/RoomDetailsServlet?roomId=${room.roomId}" class="btn btn-details">
                                View Details
                            </a>
                            <a href="${pageContext.request.contextPath}/ReservationPageServlet?roomId=${room.roomId}" class="btn btn-book">
                                Reserve Now
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="../shared/Footer.jspf" />
</body>
</html>