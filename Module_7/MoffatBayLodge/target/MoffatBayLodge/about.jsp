<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | Moffat Bay Lodge</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class='body-about'>
    <%if (session.getAttribute("loggedInUser") == null) {%>
        <jsp:include page="/shared/GuestNavbar.jspf" />
    <%} else {%>
        <jsp:include page="/shared/MemberNavbar.jspf" />
    <%}%>

    <main>
        
        <section class="hero">
        <h2>Welcome to Moffat Bay Lodge</h2>
        <p>Relax, explore, and enjoy a peaceful island getaway.</p>
        
        </section>

        <section class="content">
            <h2>About Our Lodge</h2>
                <p>
                    Nestled on the scenic shores of Moffat Bay, our lodge offers
                    guests a peaceful retreat surrounded by natural beauty. Whether
                    you are seeking relaxation or adventure, Moffat Bay Lodge provides
                    comfortable accommodations, friendly service, and unforgettable
                    experiences.
                </p>
                <p>${pageContext.request.contextPath}</p>
            <h2>Our Accommodations</h2>
                <p>
                    We offer a variety of room options including Double Full Beds,
                    Queen Rooms, Double Queen Rooms, and King Rooms to meet the needs
                    of every traveler.
                </p>
            <h2>Activities and Attractions</h2>
                <p>
                    Guests can enjoy hiking, kayaking, whale watching, scuba diving,
                    bird watching, and exploring the beauty of the island.
                </p>
            <h2>Our Mission</h2>
                <p>
                    Our mission is to provide comfortable accommodations,
                    friendly service, and a welcoming environment
                    for every guest.
                </p>
            <h2>Contact Us Today</h2>
                <p>
                    Phone: 402-555-0555
                </p>
        </section>           
    </main>
   
<jsp:include page="/shared/Footer.jspf" />
</body>
</html>
