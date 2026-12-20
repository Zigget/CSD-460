<%@ page contentType="text/html;charset=UTF-8"
         language="java" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Rooms &amp; Suites | Moffat Bay Lodge</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>

        /* =========================================
           ROOMS PAGE COLORS
        ========================================= */

        :root {
            --navy: #0b2a4a;
            --ocean: #14558a;
            --gold: #c9a86a;
            --light-gold: #e2bb78;
            --foam: #e8f2f8;
            --white: #ffffff;
            --ink: #12263a;
            --muted: #52677a;
        }

        /* =========================================
           PAGE STYLING
        ========================================= */

        body {
            margin: 0;
            padding: 0;
            background-color: var(--foam);
            color: var(--ink);
            font-family: "Segoe UI", Arial, sans-serif;
            line-height: 1.7;
        }

        /* =========================================
           NAVIGATION OVERLAP FIX
        ========================================= */

        body > header.navbar {
            position: relative !important;
            top: auto !important;
            left: auto !important;
            right: auto !important;
            bottom: auto !important;

            width: 100%;
            height: auto;

            margin: 0;
            transform: none !important;

            z-index: 1000;

            background-color: var(--navy);
        }

        /* =========================================
           ROOMS HERO SECTION
        ========================================= */

        body > section.rooms-hero {
            position: relative !important;

            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;

            width: 100%;
            min-height: 430px;
            height: auto;

            margin: 0 !important;
            padding: 75px 25px !important;

            background:
                linear-gradient(
                    rgba(11, 42, 74, 0.78),
                    rgba(20, 85, 138, 0.68)
                ),
                url("${pageContext.request.contextPath}/images/KingRoom.jpg");

            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;

            text-align: center;
            color: var(--white);

            overflow: visible;
        }

        /* =========================================
           HERO HEADING
        ========================================= */

        body > section.rooms-hero > h1 {
            display: block;

            position: relative;

            width: 100%;
            max-width: 900px;

            margin: 0 0 22px;
            padding: 10px 0;

            font-family: Georgia, "Times New Roman", serif;
            font-size: clamp(2.2rem, 5vw, 3.8rem);
            font-weight: 700;
            line-height: 1.3;

            color: var(--white);

            text-align: center;

            z-index: 1;

            text-shadow:
                0 3px 12px rgba(0, 0, 0, 0.45);
        }

        /* =========================================
           HERO DESCRIPTION
        ========================================= */

        .rooms-hero p {
            max-width: 750px;

            margin: 0 auto 25px;

            font-size: 1.15rem;
            line-height: 1.8;

            color: #f1f7fb;

            position: relative;
            z-index: 1;
        }

        /* =========================================
           HERO SEARCH BUTTON
        ========================================= */

        .rooms-hero .btn-primary {
            display: inline-block;

            padding: 14px 28px;

            background-color: var(--gold);
            color: var(--navy);

            border-radius: 8px;

            font-size: 1rem;
            font-weight: 700;

            text-decoration: none;
            text-align: center;

            position: relative;
            z-index: 1;

            transition:
                background-color 0.3s ease,
                transform 0.3s ease;
        }

        .rooms-hero .btn-primary:hover {
            background-color: var(--light-gold);
            color: var(--navy);
            transform: translateY(-2px);
        }

        /* =========================================
           MAIN CONTAINER
        ========================================= */

        .rooms-container {
            width: 92%;
            max-width: 1250px;

            margin: 55px auto;
            padding: 0 10px;
        }

        /* =========================================
           SECTION HEADING
        ========================================= */

        .rooms-heading {
            text-align: center;
            margin-bottom: 40px;
        }

        .rooms-heading h2 {
            font-family: Georgia, "Times New Roman", serif;

            font-size: clamp(2rem, 4vw, 2.6rem);

            color: var(--navy);

            margin: 0 0 15px;
        }

        .rooms-heading p {
            max-width: 750px;

            margin: 0 auto;

            color: var(--muted);
            font-size: 1.05rem;
        }

        /* =========================================
           ROOM CARDS
        ========================================= */

        .room-card {
            display: grid;
            grid-template-columns: 42% 58%;

            background-color: var(--white);

            border-radius: 18px;
            overflow: hidden;

            margin-bottom: 35px;

            border: 1px solid #e2e8f0;

            box-shadow:
                0 8px 28px rgba(11, 42, 74, 0.12);

            transition:
                transform 0.3s ease,
                box-shadow 0.3s ease;
        }

        .room-card:hover {
            transform: translateY(-4px);

            box-shadow:
                0 15px 35px rgba(11, 42, 74, 0.18);
        }

        /* =========================================
           ROOM IMAGES
        ========================================= */

        .room-image {
            display: block;

            width: 100%;
            height: 100%;
            min-height: 390px;

            object-fit: cover;
            object-position: center;
        }

        /* =========================================
           ROOM DETAILS
        ========================================= */

        .room-details {
            padding: 35px 40px;
            min-width: 0;
        }

        .room-title {
            font-family: Georgia, "Times New Roman", serif;

            font-size: 2rem;

            color: var(--navy);

            margin: 0 0 15px;
        }

        .room-description {
            color: var(--muted);

            font-size: 1rem;
            line-height: 1.8;

            margin-bottom: 20px;
        }

        /* =========================================
           ROOM FEATURES
        ========================================= */

        .room-features {
            list-style: none;

            padding: 0;
            margin: 25px 0;
        }

        .room-features li {
            padding: 8px 0;

            color: #334155;

            border-bottom: 1px solid #edf2f7;
        }

        .room-features li:last-child {
            border-bottom: none;
        }

        .room-features strong {
            color: var(--navy);
        }

        /* =========================================
           ROOM PRICE
        ========================================= */

        .room-price {
            display: inline-flex;
            align-items: baseline;
            flex-wrap: wrap;

            gap: 10px;

            padding: 15px 20px;

            background-color: #fff8eb;

            border-left: 5px solid var(--gold);
            border-radius: 8px;

            font-size: 2rem;
            font-weight: 800;

            color: var(--navy);

            margin: 20px 0;
        }

        .room-price small {
            font-size: 1rem;
            font-weight: 500;

            color: var(--muted);
        }

        /* =========================================
           ROOM BUTTONS
        ========================================= */

        .room-buttons {
            display: flex;
            flex-wrap: wrap;

            gap: 15px;

            margin-top: 20px;
        }

        .room-button {
            display: inline-block;

            padding: 14px 24px;

            border-radius: 8px;

            font-size: 0.95rem;
            font-weight: 700;

            text-align: center;
            text-decoration: none;

            transition:
                background-color 0.3s ease,
                transform 0.3s ease;
        }

        .room-button-details {
            background-color: var(--ocean);
            color: var(--white);
        }

        .room-button-details:hover {
            background-color: var(--navy);
            color: var(--white);
            transform: translateY(-2px);
        }

        .room-button-book {
            background-color: var(--gold);
            color: var(--navy);
        }

        .room-button-book:hover {
            background-color: var(--light-gold);
            color: var(--navy);
            transform: translateY(-2px);
        }

        /* =========================================
           EMPTY ROOM MESSAGE
        ========================================= */

        .rooms-message {
            max-width: 750px;

            margin: 40px auto;

            background-color: var(--white);

            text-align: center;

            padding: 50px 30px;

            border-radius: 18px;

            box-shadow:
                0 8px 28px rgba(11, 42, 74, 0.12);
        }

        .rooms-message h3 {
            font-family: Georgia, "Times New Roman", serif;

            color: var(--navy);

            font-size: 2rem;

            margin-bottom: 15px;
        }

        .rooms-message p {
            color: var(--muted);
            margin-bottom: 25px;
        }

        /* =========================================
           FOOTER
        ========================================= */

        .rooms-footer {
            background-color: var(--navy);
            color: var(--white);

            text-align: center;

            padding: 35px 20px;
        }

        .rooms-footer p {
            margin: 8px 0;
        }

        .rooms-footer a {
            color: var(--light-gold);
            text-decoration: none;
        }

        .rooms-footer a:hover {
            text-decoration: underline;
        }

        /* =========================================
           ACCESSIBILITY
        ========================================= */

        .room-button:focus-visible,
        .rooms-hero .btn-primary:focus-visible {
            outline: 3px solid var(--gold);
            outline-offset: 3px;
        }

        /* =========================================
           TABLET RESPONSIVENESS
        ========================================= */

        @media (max-width: 900px) {

            body > section.rooms-hero {
                min-height: 390px;
                padding: 65px 25px !important;
            }

            .room-card {
                grid-template-columns: 1fr;
            }

            .room-image {
                height: 300px;
                min-height: 0;
            }

            .room-details {
                padding: 30px;
            }

            .rooms-container {
                margin: 40px auto;
            }
        }

        /* =========================================
           MOBILE RESPONSIVENESS
        ========================================= */

        @media (max-width: 600px) {

            body > section.rooms-hero {
                min-height: 350px;
                padding: 55px 20px !important;
            }

            .rooms-hero h1 {
                font-size: 2.2rem;
            }

            .rooms-hero p {
                font-size: 1rem;
            }

            .rooms-hero .btn-primary {
                width: 100%;
                max-width: 280px;
            }

            .rooms-container {
                width: 95%;
                margin: 30px auto;
                padding: 0;
            }

            .rooms-heading h2 {
                font-size: 2rem;
            }

            .room-image {
                height: 230px;
            }

            .room-details {
                padding: 22px;
            }

            .room-title {
                font-size: 1.6rem;
            }

            .room-price {
                font-size: 1.5rem;
                padding: 12px 15px;
            }

            .room-buttons {
                flex-direction: column;
            }

            .room-button {
                width: 100%;
            }

            .rooms-message {
                padding: 35px 20px;
            }
        }

        /* =========================================
           REDUCED MOTION
        ========================================= */

        @media (prefers-reduced-motion: reduce) {

            .room-card,
            .room-button,
            .rooms-hero .btn-primary {
                transition: none;
            }
        }

    </style>

</head>

<body>

<!-- ===================================== -->
<!-- NAVIGATION -->
<!-- ===================================== -->

<header class="navbar">

    <div class="logo">

        <ul>

            <li>
                <img
                    src="${pageContext.request.contextPath}/images/logo.jpg"
                    alt="Moffat Bay Lodge"
                    width="70"
                    height="70">
            </li>

            <li>
                <h2>Moffat Bay Lodge</h2>
                <p>Welcome to the Bay</p>
            </li>

        </ul>

    </div>

    <nav aria-label="Main navigation">

        <ul class="nav-links">

            <li>
                <a href="${pageContext.request.contextPath}/index.jsp">
                    Home
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/RoomsServlet"
                   aria-current="page">
                    Rooms
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/attractions">
                    Attractions
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/about.jsp">
                    About Us
                </a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/SearchReservationServlet">
                    Look Up Reservation
                </a>
            </li>

            <!-- LOGGED-IN CUSTOMER -->

            <c:if test="${not empty sessionScope.loggedInUser}">

                <li class="account-menu">

                    <details class="account-dropdown">

                        <summary>
                            Account
                            <span aria-hidden="true">&#9662;</span>
                        </summary>

                        <ul class="dropdown-content">

                            <li>
                                <a href="${pageContext.request.contextPath}/MyReservationsServlet">
                                    My Reservations
                                </a>
                            </li>

                            <li>
                                <a href="${pageContext.request.contextPath}/my-favorites">
                                    My Favorites
                                </a>
                            </li>

                            <li>
                                <a href="${pageContext.request.contextPath}/LogoutServlet">
                                    Logout
                                </a>
                            </li>

                        </ul>

                    </details>

                </li>

            </c:if>

            <!-- VISITORS -->

            <c:if test="${empty sessionScope.loggedInUser}">

                <li>
                    <a href="${pageContext.request.contextPath}/login.jsp">
                        Login
                    </a>
                </li>

                <li>
                    <a href="${pageContext.request.contextPath}/register.jsp">
                        Register
                    </a>
                </li>

            </c:if>

        </ul>

    </nav>

</header>


<!-- ===================================== -->
<!-- ROOMS HERO -->
<!-- ===================================== -->

<section class="rooms-hero">

    <h1>Rooms &amp; Suites</h1>

    <p>
        Discover comfortable waterfront accommodations
        designed for relaxation, adventure,
        and memorable stays.
    </p>

    <a href="${pageContext.request.contextPath}/SearchRooms.jsp"
       class="btn-primary">

        Search Available Rooms

    </a>

</section>


<!-- ===================================== -->
<!-- ROOM LISTINGS -->
<!-- ===================================== -->

<main class="rooms-container">

    <div class="rooms-heading">

        <h2>Find Your Perfect Stay</h2>

        <p>
            Explore our accommodations and choose
            the room that best fits your needs.
        </p>

    </div>

    <c:choose>

        <c:when test="${empty rooms}">

            <div class="rooms-message">

                <h3>No Rooms Available</h3>

                <p>
                    No rooms currently match your search criteria.
                    Please try different dates or check back later.
                </p>

                <a href="${pageContext.request.contextPath}/SearchRooms.jsp"
                   class="btn-primary">

                    Search Again

                </a>

            </div>

        </c:when>

        <c:otherwise>

            <c:forEach var="room" items="${rooms}">

                <article class="room-card">

                    <!-- ROOM IMAGE -->

                    <c:choose>

                        <c:when test="${not empty room.imageUrl}">

                            <img
                                src="${pageContext.request.contextPath}/${room.imageUrl}"
                                alt="${room.roomTypeName}"
                                class="room-image"
                                loading="lazy">

                        </c:when>

                        <c:otherwise>

                            <img
                                src="${pageContext.request.contextPath}/images/rooms/default-room.jpg"
                                alt="Room"
                                class="room-image"
                                loading="lazy">

                        </c:otherwise>

                    </c:choose>


                    <!-- ROOM DETAILS -->

                    <div class="room-details">

                        <h2 class="room-title">
                            <c:out value="${room.roomTypeName}" />
                        </h2>

                        <p class="room-description">
                            <c:out value="${room.description}" />
                        </p>


                        <!-- ROOM FEATURES -->

                        <ul class="room-features">

                            <li>
                                <strong>Guests:</strong>
                                <c:out value="${room.maxGuests}" />
                            </li>

                            <li>
                                <strong>View:</strong>
                                <c:out value="${room.viewType}" />
                            </li>

                            <li>
                                <strong>Room Number:</strong>
                                <c:out value="${room.roomNumber}" />
                            </li>

                            <li>✓ Complimentary Wi-Fi</li>
                            <li>✓ Smart TV</li>
                            <li>✓ Premium Bedding</li>
                            <li>✓ Coffee Maker</li>
                            <li>✓ Air Conditioning</li>
                            <li>✓ Mini Refrigerator</li>

                        </ul>


                        <!-- NIGHTLY PRICE -->

                        <div class="room-price">

                            $<fmt:formatNumber
                                value="${room.pricePerNight}"
                                minFractionDigits="2"
                                maxFractionDigits="2" />

                            <small>per night</small>

                        </div>


                        <!-- ACTION BUTTONS -->

                        <div class="room-buttons">

                            <c:url var="roomDetailsUrl"
                                   value="/RoomDetailsServlet">

                                <c:param name="roomId"
                                         value="${room.roomId}" />

                            </c:url>

                            <a href="${roomDetailsUrl}"
                               class="room-button room-button-details">

                                View Details

                            </a>


                            <c:choose>

                                <c:when test="${not empty sessionScope.loggedInUser}">

                                    <c:url var="reserveUrl"
                                           value="/ReservationPageServlet">

                                        <c:param name="roomId"
                                                 value="${room.roomId}" />

                                    </c:url>

                                    <a href="${reserveUrl}"
                                       class="room-button room-button-book">

                                        Reserve Now

                                    </a>

                                </c:when>

                                <c:otherwise>

                                    <a href="${pageContext.request.contextPath}/login.jsp"
                                       class="room-button room-button-book">

                                        Login to Reserve

                                    </a>

                                </c:otherwise>

                            </c:choose>

                        </div>

                    </div>

                </article>

            </c:forEach>

        </c:otherwise>

    </c:choose>

</main>


<!-- ===================================== -->
<!-- FOOTER -->
<!-- ===================================== -->

<footer class="rooms-footer">

    <p>
        &copy; 2026 Moffat Bay Lodge.
        All Rights Reserved.
    </p>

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