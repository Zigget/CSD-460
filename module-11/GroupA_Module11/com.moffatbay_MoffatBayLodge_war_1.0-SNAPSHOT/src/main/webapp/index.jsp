<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Moffat Bay Lodge</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

<!-- ===================================== -->
<!-- NAVIGATION BAR -->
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
                <a href="${pageContext.request.contextPath}/RoomsServlet">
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

            <!-- GUEST CUSTOMER -->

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
<!-- WELCOME BANNER -->
<!-- ===================================== -->

<c:if test="${not empty sessionScope.loggedInUser}">

    <section class="welcome-banner">

        <h2>
            Welcome Back,
            <c:out value="${sessionScope.loggedInUser.firstName}" />!
        </h2>

        <p>
            Manage your reservations,
            save attractions,
            and plan your next stay
            at Moffat Bay Lodge.
        </p>

    </section>

</c:if>


<!-- ===================================== -->
<!-- HERO SECTION -->
<!-- ===================================== -->

<section class="hero-section">

    <div class="hero-overlay">

        <div class="hero-content">

            <h1>
                Welcome to Moffat Bay Lodge
            </h1>

            <p>
                Experience breathtaking coastal views,
                luxurious accommodations,
                and unforgettable adventures.
            </p>

            <div class="hero-buttons">

                <!-- PRIMARY BOOKING BUTTON -->

                <a href="${pageContext.request.contextPath}/RoomsServlet"
                   class="btn-primary">

                    Book Your Stay

                </a>

                <c:if test="${empty sessionScope.loggedInUser}">

                    <a href="${pageContext.request.contextPath}/login.jsp"
                       class="btn-secondary">

                        Member Login

                    </a>

                    <a href="${pageContext.request.contextPath}/register.jsp"
                       class="btn-secondary">

                        Create Account

                    </a>

                </c:if>

                <c:if test="${not empty sessionScope.loggedInUser}">

                    <a href="${pageContext.request.contextPath}/MyReservationsServlet"
                       class="btn-secondary">

                        My Reservations

                    </a>

                </c:if>

                <a href="${pageContext.request.contextPath}/attractions"
                   class="btn-secondary">

                    Explore Attractions

                </a>

            </div>

        </div>

    </div>

</section>


<!-- ===================================== -->
<!-- INTRODUCTION -->
<!-- ===================================== -->

<section class="content-section">

    <h2>Welcome to Moffat Bay Lodge</h2>

    <p>
        Nestled along the scenic Pacific Northwest coastline,
        Moffat Bay Lodge offers guests a unique combination of
        luxury, comfort, and adventure.

        Whether you are seeking a relaxing getaway,
        a family vacation,
        or a memorable outdoor experience,
        our lodge provides everything needed
        for an unforgettable stay.
    </p>

</section>


<!-- ===================================== -->
<!-- FEATURED ACCOMMODATIONS -->
<!-- ===================================== -->

<section id="rooms" class="content-section">

    <h2>Featured Accommodations</h2>

    <p>
        Discover comfortable accommodations
        designed for relaxation and memorable stays.
    </p>

    <div class="service-grid">

        <!-- OCEAN VIEW SUITE -->

        <div class="service-card">

            <img
                src="${pageContext.request.contextPath}/images/KingRoom.jpg"
                alt="Ocean View Suite">

            <h3>Ocean View Suite</h3>

            <p>
                Enjoy spectacular waterfront views,
                luxury amenities,
                and premium comfort.
            </p>

        </div>

        <!-- FAMILY CABIN -->

        <div class="service-card">

            <img
                src="${pageContext.request.contextPath}/images/QueenRoom.jpg"
                alt="Family Cabin">

            <h3>Family Cabin</h3>

            <p>
                Spacious accommodations perfect
                for family vacations and group travel.
            </p>

        </div>

        <!-- EXECUTIVE RETREAT -->

        <div class="service-card">

            <img
                src="${pageContext.request.contextPath}/images/BusinessRoom.jpg"
                alt="Executive Retreat">

            <h3>Executive Retreat</h3>

            <p>
                Elegant lodging for business
                and executive travelers.
            </p>

        </div>

    </div>

    <div class="section-action">

        <a href="${pageContext.request.contextPath}/RoomsServlet"
           class="btn-primary">

            View Rooms and Availability

        </a>

    </div>

</section>


<!-- ===================================== -->
<!-- ACTIVITIES AND ATTRACTIONS -->
<!-- ===================================== -->

<section id="services" class="content-section">

    <h2>Activities and Attractions</h2>

    <p>
        Explore exciting outdoor adventures
        and unforgettable experiences
        near Moffat Bay Lodge.
    </p>

    <div class="service-grid">

        <!-- HIKING -->

        <div class="service-card">

            <img
                src="${pageContext.request.contextPath}/images/hiking.png"
                alt="Rain Forest Hiking"
                loading="lazy">

            <h3>Scenic Hiking</h3>

            <p>
                Explore miles of coastal trails
                and breathtaking viewpoints.
            </p>

        </div>

        <!-- WHALE WATCHING -->

        <div class="service-card">

            <img
                src="${pageContext.request.contextPath}/images/whale-watching.png"
                alt="Whale Watching"
                loading="lazy">

            <h3>Wildlife Adventures</h3>

            <p>
                Experience whale watching,
                birding,
                and nature excursions.
            </p>

        </div>

        <!-- KAYAKING -->

        <div class="service-card">

            <img
                src="${pageContext.request.contextPath}/images/kayaking.png"
                alt="Sea Kayaking"
                loading="lazy">

            <h3>Water Activities</h3>

            <p>
                Enjoy kayaking,
                boating,
                and unforgettable waterfront experiences.
            </p>

        </div>

    </div>

    <div class="section-action">

        <a href="${pageContext.request.contextPath}/attractions"
           class="btn-primary">

            View All Attractions

        </a>

    </div>

</section>


<!-- ===================================== -->
<!-- WHY CHOOSE MOFFAT BAY -->
<!-- ===================================== -->

<section class="content-section">

    <h2>Why Choose Moffat Bay Lodge?</h2>

    <ul class="feature-list">

        <li>Oceanfront Accommodations</li>

        <li>Luxury Guest Rooms and Suites</li>

        <li>Professional Hospitality Services</li>

        <li>Family-Friendly Environment</li>

        <li>Adventure and Recreation Packages</li>

        <li>Secure Online Reservations</li>

        <li>Exclusive Member Promotions</li>

    </ul>

</section>


<!-- ===================================== -->
<!-- RESERVATION LOOKUP -->
<!-- ===================================== -->

<section class="content-section reservation-section">

    <h2>Manage Your Reservation</h2>

    <p>
        Already have a reservation?

        Use our Reservation Lookup feature
        to search using your Reservation ID
        or Email Address.
    </p>

    <div class="section-action">

        <a href="${pageContext.request.contextPath}/SearchReservationServlet"
           class="btn-primary">

            Look Up Reservation

        </a>

    </div>

</section>


<!-- ===================================== -->
<!-- FOOTER -->
<!-- ===================================== -->

<footer class="footer">

    <p>
        Copyright 2026 Moffat Bay Lodge.
        All Rights Reserved.
    </p>

</footer>

</body>

</html>
