<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Rooms - Moffat Bay Lodge</title>
<link rel="../css/stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="container">

    <div class="header">

        <h1>Available Rooms</h1>

    </div>

    <div class="search-summary">

        <h3>Your Search</h3>

        <p>
            <strong>Check-In:</strong>
            ${checkIn}
        </p>

        <p>
            <strong>Check-Out:</strong>
            ${checkOut}
        </p>

        <p>
            <strong>Guests:</strong>
            ${guestCount}
        </p>

        <p>
            <strong>Rooms Found:</strong>
            ${roomCount}
        </p>

    </div>

    <c:choose>

        <c:when test="${empty rooms}">

            <div class="no-results">

                <h2>No Rooms Available</h2>

                <p>
                    Sorry, no rooms are available for the selected dates.
                </p>

                <a href="${pageContext.request.contextPath}/rooms/SearchRooms.jsp"
                   class="btn back-btn">

                    Search Again

                </a>

                <a href="${pageContext.request.contextPath}/RoomsServlet"
                   class="btn">

                    View All Rooms

                </a>

            </div>

        </c:when>

        <c:otherwise>

            <c:forEach var="room"
                       items="${rooms}">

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
                                Room Number:
                                ${room.roomNumber}
                            </li>

                            <li>
                                Maximum Guests:
                                ${room.maxGuests}
                            </li>

                            <li>
                                View:
                                ${room.viewType}
                            </li>

                            <li>Free Wi‑Fi</li>
                            <li>Smart TV</li>
                            <li>Coffee Maker</li>
                            <li>Mini Refrigerator</li>

                        </ul>

                        <div class="price">

                            $<fmt:formatNumber value="${room.pricePerNight}" pattern="#0.00" />

                            <small>
                                per night
                            </small>

                        </div>

                        <div class="button-group">

                            <a href="${pageContext.request.contextPath}/RoomDetailsServlet?roomId=${room.roomId}"
                               class="btn">

                                View Details

                            </a>

                            <a href="${pageContext.request.contextPath}/ReservationPageServlet?roomId=${room.roomId}"
                               class="btn btn-book">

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