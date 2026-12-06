<%--
    Moffat Bay Lodge
    CSD-460 Team Project

    About Us Page

    Displays information about:
    - The Lodge
    - Accommodations
    - Attractions
    - Mission
    - Contact Information
--%>

<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>About Us | Moffat Bay Lodge</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/about.css">

</head>

<body>

<header>

    <nav class="navbar">

        <div class="logo">
            <h1>Moffat Bay Lodge</h1>
        </div>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/index.jsp">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/about.jsp">
                About Us
            </a>

            <a href="${pageContext.request.contextPath}/login.jsp">
                Login
            </a>

            <a href="${pageContext.request.contextPath}/register.jsp">
                Register
            </a>

        </div>

    </nav>

</header>

<!-- HERO -->

<section class="hero">

    <div class="hero-content">

        <h2>Welcome to Moffat Bay Lodge</h2>

        <p>
            Experience breathtaking coastal views,
            luxurious accommodations,
            and unforgettable adventures.
        </p>

    </div>

</section>

<!-- ABOUT -->

<section class="content-section">

    <h2>About Moffat Bay Lodge</h2>

    <p>
        Located on the beautiful Pacific Northwest shoreline,
        Moffat Bay Lodge provides a relaxing retreat for families,
        vacationers, and outdoor enthusiasts.
    </p>

    <p>
        Our guests enjoy world-class hospitality,
        beautiful waterfront scenery,
        and comfortable accommodations
        designed to create lasting memories.
    </p>

</section>

<!-- ACCOMMODATIONS -->

<section class="content-section">

    <h2>Our Accommodations</h2>

    <div class="card-grid">

        <div class="card">
            <h3>Double Full</h3>
            <p>
                Comfortable lodging ideal for families.
            </p>
        </div>

        <div class="card">
            <h3>Queen Rooms</h3>
            <p>
                Spacious accommodations for couples.
            </p>
        </div>

        <div class="card">
            <h3>Double Queen</h3>
            <p>
                Added comfort for larger groups.
            </p>
        </div>

        <div class="card">
            <h3>King Suites</h3>
            <p>
                Luxury accommodations featuring premium amenities.
            </p>
        </div>

    </div>

</section>

<!-- ATTRACTIONS -->

<section class="content-section">

    <h2>Activities & Attractions</h2>

    <ul class="feature-list">

        <li>Whale Watching</li>

        <li>Scenic Hiking Trails</li>

        <li>Kayaking Adventures</li>

        <li>Fishing Excursions</li>

        <li>Scuba Diving</li>

        <li>Wildlife Photography</li>

    </ul>

</section>

<!-- MISSION -->

<section class="content-section">

    <h2>Our Mission</h2>

    <p>
        Our mission is to provide exceptional guest experiences,
        comfortable accommodations, and memorable adventures while
        maintaining the natural beauty of the Moffat Bay region.
    </p>

</section>

<!-- WHY CHOOSE US -->

<section class="content-section">

    <h2>Why Choose Moffat Bay Lodge?</h2>

    <ul class="feature-list">

        <li>Luxury Accommodations</li>

        <li>Oceanfront Views</li>

        <li>Family-Friendly Environment</li>

        <li>Adventure Packages</li>

        <li>Secure Online Reservations</li>

        <li>Outstanding Customer Service</li>

    </ul>

</section>


<!-- Contact Us Section -->
<section class="contact-section">

    <h2>Contact Us</h2>

    <p class="contact-intro">
        We are committed to making your stay at
        Moffat Bay Lodge exceptional. Whether you
        have questions about reservations,
        accommodations, special events, or activities,
        our team is ready to assist.
    </p>

    <div class="contact-grid">

        <div class="contact-card">
            <h3>Reservations</h3>

            <p>
                Need help booking a room?
                Our reservation specialists are available
                to assist with room selection and availability.
            </p>

            <p><strong>Phone:</strong> (360) 555-1000</p>
            <p><strong>Email:</strong> reservations@moffatbaylodge.com</p>

        </div>

        <div class="contact-card">

            <h3>Guest Services</h3>

            <p>
                Questions about your stay,
                amenities, attractions,
                or special requests?
            </p>

            <p><strong>Phone:</strong> (360) 555-1234</p>
            <p><strong>Email:</strong> guests@moffatbaylodge.com</p>

        </div>

        <div class="contact-card">

            <h3>Business Hours</h3>

            <p>
                Monday - Sunday
            </p>

            <p>
                8:00 AM - 8:00 PM
            </p>

            <p>
                24-Hour Front Desk Assistance
            </p>

        </div>

        <div class="contact-card">

            <h3>Location</h3>

            <p>
                Moffat Bay Lodge<br>
                123 Coastal View Drive<br>
                Moffat Bay, WA 98200
            </p>

        </div>

    </div>

    <!-- Contact Form -->

    <div class="contact-form-container">

        <h3>Send Us a Message</h3>

        <form action="#" method="post">

            <div class="form-row">

                <input type="text"
                       name="fullName"
                       placeholder="Full Name"
                       required>

                <input type="email"
                       name="email"
                       placeholder="Email Address"
                       required>

            </div>

            <input type="text"
                   name="subject"
                   placeholder="Subject"
                   required>

            <textarea
                    name="message"
                    rows="6"
                    placeholder="How can we help you?"
                    required></textarea>

            <button type="submit">
                Send Message
            </button>

        </form>

    </div>

    <!-- Guest Services -->

    <div class="guest-services">

        <h3>Guest Services Available</h3>

        <ul>

            <li>Room Reservations</li>

            <li>Vacation Packages</li>

            <li>Event Planning Assistance</li>

            <li>Special Accommodation Requests</li>

            <li>Transportation Information</li>

            <li>Local Attraction Recommendations</li>

            <li>Guest Support Services</li>

        </ul>

    </div>

    <!-- Emergency Contact -->

    <div class="emergency-box">

        <h3>Emergency Assistance</h3>

        <p>
            For urgent matters involving guests currently
            staying at the lodge, please call:
        </p>

        <h4>(360) 555-9999</h4>

    </div>

    <!-- Social Media -->

    <div class="social-contact">

        <h3>Stay Connected</h3>

        <p>

            Facebook |
            Instagram |
            X (Twitter) |
            YouTube

        </p>

        <p>
            Follow us for special promotions,
            seasonal packages,
            and upcoming events.
        </p>

    </div>

</section>