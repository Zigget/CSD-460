<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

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

<header class="navbar">

    <div class="logo">

        <ul>

            <li>

                <img src="${pageContext.request.contextPath}/images/logo.jpg"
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

    <nav>

        <ul>

            <li>

                <a href="${pageContext.request.contextPath}/index.jsp">
                    Home
                </a>

            </li>

            <li>

                <a href="#rooms">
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

            <c:if test="${not empty sessionScope.loggedInUser}">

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

            </c:if>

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

<c:if test="${not empty sessionScope.loggedInUser}">

    <section class="welcome-banner">

        <h2>

            Welcome Back,
            ${sessionScope.loggedInUser.firstName}!

        </h2>

        <p>

            Manage your reservations,
            save attractions,
            and plan your next stay
            at Moffat Bay Lodge.

        </p>

    </section>

</c:if>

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

                <c:if test="${empty sessionScope.loggedInUser}">

                    <a href="${pageContext.request.contextPath}/login.jsp"
                       class="btn-primary">

                        Member Login

                    </a>

                    <a href="${pageContext.request.contextPath}/register.jsp"
                       class="btn-secondary">

                        Create Account

                    </a>

                    <a href="${pageContext.request.contextPath}/attractions"
                       class="btn-secondary">

                        Explore Attractions

                    </a>

                </c:if>

                <c:if test="${not empty sessionScope.loggedInUser}">

                    <a href="${pageContext.request.contextPath}/MyReservationsServlet"
                       class="btn-primary">

                        My Reservations

                    </a>

                    <a href="${pageContext.request.contextPath}/attractions"
                       class="btn-secondary">

                        Explore Attractions

                    </a>

                </c:if>

            </div>

        </div>

    </div>

</section>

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

<section id="rooms"
         class="content-section">

    <h2>Featured Accommodations</h2>

    <div class="service-grid">

        <div class="service-card">

            <img src="${pageContext.request.contextPath}/images/KingRoom.jpg"
                 alt="Ocean View Suite">

            <h3>Ocean View Suite</h3>

            <p>

                Enjoy spectacular waterfront views,
                luxury amenities,
                and premium comfort.

            </p>

        </div>

        <div class="service-card">

            <img src="${pageContext.request.contextPath}/images/QueenRoom.jpg"
                 alt="Family Cabin">

            <h3>Family Cabin</h3>

            <p>

                Spacious accommodations perfect
                for family vacations and group travel.

            </p>

        </div>

        <div class="service-card">

            <img src="${pageContext.request.contextPath}/images/BusinessRoom.jpg"
                 alt="Executive Retreat">

            <h3>Executive Retreat</h3>

            <p>

                Elegant lodging for business
                and executive travelers.

            </p>

        </div>

    </div>

</section>

<section id="services"
         class="content-section">

    <h2>Activities and Attractions</h2>

    <div class="service-grid">

        <div class="service-card">

            <h3>Scenic Hiking</h3>

            <p>

                Explore miles of coastal trails
                and breathtaking viewpoints.

            </p>

        </div>

        <div class="service-card">

            <h3>Wildlife Adventures</h3>

            <p>

                Experience whale watching,
                birding,
                and nature excursions.

            </p>

        </div>

        <div class="service-card">

            <h3>Water Activities</h3>

            <p>

                Enjoy kayaking,
                boating,
                and unforgettable waterfront experiences.

            </p>

        </div>

    </div>

    <p style="margin-top:30px;">

        <a href="${pageContext.request.contextPath}/attractions"
           class="btn-primary">

            View All Attractions

        </a>

    </p>

</section>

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

<section class="content-section">

    <h2>Manage Your Reservation</h2>

    <p>

        Already have a reservation?
        Use our Reservation Lookup feature
        to search using your Reservation ID
        or Email Address.

    </p>

    <p>

        <a href="${pageContext.request.contextPath}/SearchReservationServlet"
           class="btn-primary">

            Look Up Reservation

        </a>

    </p>

</section>

<footer class="footer">

    <p>

        Copyright 2026 Moffat Bay Lodge.
        All Rights Reserved.

    </p>

</footer>

</body>

</html>