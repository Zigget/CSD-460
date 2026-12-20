
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Available Rooms - Moffat Bay Lodge</title>

    <style>

        body{
            font-family:Arial,sans-serif;
            margin:0;
            background:#f4f6f9;
        }

        /* Page header */

        .hero{
            background:#003366;
            color:white;
            text-align:center;
            padding:40px 20px;
        }

        .hero h1{
            margin:0;
            font-size:36px;
        }

        .hero p{
            font-size:18px;
            margin-top:15px;
        }

        /* Main container */

        .container{
            width:90%;
            max-width:1200px;
            margin:40px auto;
        }

        .top-nav{
            text-align:center;
            margin-bottom:30px;
        }

        /* Search summary */

        .search-summary{
            background:white;
            padding:25px;
            border-radius:15px;
            margin-bottom:30px;
            box-shadow:0 4px 15px rgba(0,0,0,.12);
            border-left:5px solid #006699;
        }

        .search-summary h3{
            color:#003366;
            margin-top:0;
        }

        .search-grid{
            display:grid;
            grid-template-columns:repeat(4,1fr);
            gap:20px;
        }

        .search-item{
            background:#f4f6f9;
            padding:15px;
            border-radius:8px;
        }

        .search-item strong{
            display:block;
            color:#003366;
            margin-bottom:8px;
        }

        /* Improved room card layout */

        .room-card{
            display:grid;
            grid-template-columns:40% 60%;
            background:white;
            margin-bottom:30px;
            border-radius:15px;
            overflow:hidden;
            box-shadow:0 4px 15px rgba(0,0,0,.12);
        }

        /* Full-height room image */

        .room-image{
            width:100%;
            height:100%;
            min-height:350px;
            object-fit:cover;
            display:block;
        }

        /* Room information */

        .room-details{
            padding:30px;
            box-sizing:border-box;
            min-width:0;
        }

        .room-title{
            color:#003366;
            margin-top:0;
            margin-bottom:15px;
            font-size:28px;
        }

        .room-details p{
            color:#444;
            line-height:1.6;
        }

        /* Room features */

        .features{
            list-style:none;
            padding:0;
            margin:20px 0;
        }

        .features li{
            margin-bottom:8px;
            color:#333;
            line-height:1.4;
        }

        /* Room price */

        .price{
            font-size:28px;
            font-weight:bold;
            color:#006699;
            margin:20px 0;
        }

        .price small{
            font-size:18px;
        }

        /* Buttons */

        .btn{
            display:inline-block;
            background:#006699;
            color:white;
            text-decoration:none;
            padding:12px 18px;
            border-radius:6px;
            margin-right:10px;
            transition:background-color 0.3s;
        }

        .btn:hover{
            background:#004466;
        }

        .btn-book{
            background:#28a745;
        }

        .btn-book:hover{
            background:#218838;
        }

        .back-btn{
            background:#666;
        }

        .back-btn:hover{
            background:#444;
        }

        .button-group{
            display:flex;
            flex-wrap:wrap;
            gap:12px;
            margin-top:20px;
        }

        .button-group .btn{
            margin-right:0;
        }

        /* No rooms available */

        .no-results{
            background:white;
            padding:40px;
            text-align:center;
            border-radius:15px;
            box-shadow:0 4px 15px rgba(0,0,0,.12);
        }

        .no-results h2{
            color:#003366;
        }

        .no-results p{
            color:#444;
            margin-bottom:25px;
        }

        /* Footer */

        .footer{
            text-align:center;
            padding:20px;
            background:#003366;
            color:white;
            margin-top:40px;
        }

        .footer a{
            color:white;
            text-decoration:none;
        }

        .footer a:hover{
            text-decoration:underline;
        }

        /* Mobile responsive design */

        @media(max-width:900px){

            .room-card{
                grid-template-columns:1fr;
            }

            .room-image{
                width:100%;
                height:280px;
                min-height:0;
            }

            .room-details{
                padding:20px;
            }

            .search-grid{
                grid-template-columns:repeat(2,1fr);
            }

            .button-group{
                flex-direction:column;
                gap:10px;
            }

            .btn{
                text-align:center;
                margin-right:0;
            }

            .top-nav .btn,
            .no-results .btn{
                margin:5px;
            }
        }

        @media(max-width:480px){

            .container{
                width:95%;
                margin:20px auto;
            }

            .hero h1{
                font-size:28px;
            }

            .hero p{
                font-size:16px;
            }

            .search-grid{
                grid-template-columns:1fr;
            }

            .room-title{
                font-size:24px;
            }

            .room-image{
                height:230px;
            }

            .price{
                font-size:24px;
            }

            .no-results{
                padding:20px;
            }
        }

    </style>

</head>

<body>

<!-- Page header -->

<div class="hero">

    <h1>Available Rooms</h1>

    <p>
        Find your perfect stay at Moffat Bay Lodge.
    </p>

</div>

<!-- Main container -->

<div class="container">

    <!-- Navigation buttons -->

    <div class="top-nav">

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="btn">

            Home

        </a>

        <a href="${pageContext.request.contextPath}/SearchRooms.jsp"
           class="btn btn-book">

            Search Again

        </a>

        <a href="${pageContext.request.contextPath}/RoomsServlet"
           class="btn">

            View All Rooms

        </a>

    </div>

    <!-- Search summary -->

    <div class="search-summary">

        <h3>Your Search Details</h3>

        <div class="search-grid">

            <div class="search-item">

                <strong>Check-In</strong>

                ${checkIn}

            </div>

            <div class="search-item">

                <strong>Check-Out</strong>

                ${checkOut}

            </div>

            <div class="search-item">

                <strong>Guests</strong>

                ${guestCount}

            </div>

            <div class="search-item">

                <strong>Rooms Found</strong>

                ${roomCount}

            </div>

        </div>

    </div>

    <c:choose>

         <%-- Display message when no rooms are available --%>

        <c:when test="${empty rooms}">

            <div class="no-results">

                <h2>No Rooms Available</h2>

                <p>
                    Sorry, no rooms are available for the selected
                    dates and number of guests.
                    Please try different dates.
                </p>

                <a href="${pageContext.request.contextPath}/SearchRooms.jsp"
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

            <!-- Display available rooms dynamically -->

            <c:forEach var="room" items="${rooms}">

                <div class="room-card">

                    <!-- Display room image -->

                    <c:choose>

                        <c:when test="${not empty room.imageUrl}">

                            <img src="${pageContext.request.contextPath}/${room.imageUrl}"
                                 alt="${room.roomTypeName}"
                                 class="room-image">

                        </c:when>

                        <c:otherwise>

                            <img src="${pageContext.request.contextPath}/images/rooms/default-room.jpg"
                                 alt="Room"
                                 class="room-image">

                        </c:otherwise>

                    </c:choose>

                    <!-- Room information -->

                    <div class="room-details">

                        <h2 class="room-title">

                            ${room.roomTypeName}

                        </h2>

                        <p>

                            ${room.description}

                        </p>

                        <ul class="features">

                            <li>
                                <strong>Guests:</strong>
                                ${room.maxGuests}
                            </li>

                            <li>
                                <strong>View:</strong>
                                ${room.viewType}
                            </li>

                            <li>
                                <strong>Room Number:</strong>
                                ${room.roomNumber}
                            </li>

                            <li>✓ Complimentary Wi-Fi</li>

                            <li>✓ Smart TV</li>

                            <li>✓ Coffee Maker</li>

                            <li>✓ Mini Refrigerator</li>

                        </ul>

                        <!-- Format price to two decimal places -->

                        <div class="price">

                            $<fmt:formatNumber
                                    value="${room.pricePerNight}"
                                    minFractionDigits="2"
                                    maxFractionDigits="2"/>

                            <small>per night</small>

                        </div>

                        <!-- Room action buttons -->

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

<!-- Footer -->

<footer class="footer">

    <p>© 2026 Moffat Bay Lodge</p>

    <p>

        <a href="${pageContext.request.contextPath}/index.jsp">

            Home

        </a>

        |

        <a href="${pageContext.request.contextPath}/SearchReservationServlet">

            Reservation Lookup

        </a>

    </p>

</footer>

</body>
</html>
