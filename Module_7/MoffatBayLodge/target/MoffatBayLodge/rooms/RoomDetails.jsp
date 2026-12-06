<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Room Details | Moffat Bay Lodge</title>
<link rel="stylesheet" href="../css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="container">

<c:choose>

    <c:when test="${empty room}">

        <div class="error">

            <h2>Room Not Found</h2>

            <p>
                The requested room could not be located.
            </p>

            <a href="${pageContext.request.contextPath}/RoomsServlet" class="btn btn-rooms">
                Back to Rooms
            </a>

        </div>

    </c:when>

    <c:otherwise>

        <div class="room-card">

            <img src="${pageContext.request.contextPath}/${room.imageUrl}"
                 alt="${room.roomTypeName}"
                 class="room-image">

            <div class="content">

                <h1>
                    ${room.roomTypeName}
                </h1>

                <p class="description">
                    ${room.description}
                </p>

                <div class="info-grid">

                    <div class="info-box">

                        <div class="label">
                            Room Number
                        </div>

                        <div>
                            ${room.roomNumber}
                        </div>

                    </div>

                    <div class="info-box">

                        <div class="label">
                            View
                        </div>

                        <div>
                            ${room.viewType}
                        </div>

                    </div>

                    <div class="info-box">

                        <div class="label">
                            Maximum Guests
                        </div>

                        <div>
                            ${room.maxGuests}
                        </div>

                    </div>

                    <div class="info-box">

                        <div class="label">
                            Rate Per Night
                        </div>

                        <div class="price">
                            $<fmt:formatNumber value="${room.pricePerNight}" pattern="#0.00" />
                        </div>

                    </div>

                </div>

                <h2 class="section-title">
                    Room Amenities
                </h2>

                <ul class="amenities">

                    <c:choose>

                        <c:when test="${not empty amenities}">

                            <c:forEach var="amenity"
                                       items="${amenities}">

                                <li>${amenity}</li>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <li>Complimentary Wi‑Fi</li>
                            <li>Smart TV</li>
                            <li>Coffee Maker</li>
                            <li>Mini Refrigerator</li>
                            <li>Air Conditioning</li>

                        </c:otherwise>

                    </c:choose>

                </ul>

                <div class="actions">

                    <a href="${pageContext.request.contextPath}/rooms/SearchRooms.jsp"
                       class="btn btn-search">

                        Search Rooms

                    </a>

                    <a href="${pageContext.request.contextPath}/RoomsServlet"
                       class="btn btn-rooms">

                        View All Rooms

                    </a>

                    <a href="${pageContext.request.contextPath}/ReservationPageServlet?roomId=${room.roomId}"
                       class="btn btn-book">

                        Reserve This Room

                    </a>

                </div>

            </div>

        </div>

    </c:otherwise>

</c:choose>

</div>
<jsp:include page="../shared/Footer.jspf" />
</body>
</html>