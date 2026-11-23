<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Available Rooms | Moffat Bay Lodge</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="../shared/MemberNavbar.jspf" %>
<div class="container">

<div class="search-card">

<h1 class="page-title">
    Search Available Rooms
</h1>

<c:if test="${not empty errorMessage}">
    <div class="error">
        ${errorMessage}
    </div>
</c:if>

<div class="info">

    Search by your preferred dates and number of guests.

</div>

<form action="${pageContext.request.contextPath}/AvailabilityServlet"
      method="post">

    <div class="form-row">

        <div class="form-group">

            <label for="checkIn">
                Check-In Date
            </label>

            <input type="date"
                   id="checkIn"
                   name="checkIn"
                   required>

        </div>

        <div class="form-group">

            <label for="checkOut">
                Check-Out Date
            </label>

            <input type="date"
                   id="checkOut"
                   name="checkOut"
                   required>

        </div>

    </div>

    <div class="form-row">

        <div class="form-group">

            <label for="adults">
                Adults
            </label>

            <select id="adults"
                    name="adults">

                <option value="1">1</option>
                <option value="2">2</option>
                <option value="3">3</option>
                <option value="4">4</option>

            </select>

        </div>

        <div class="form-group">

            <label for="children">
                Children
            </label>

            <select id="children"
                    name="children">

                <option value="0">0</option>
                <option value="1">1</option>
                <option value="2">2</option>
                <option value="3">3</option>

            </select>

        </div>

    </div>

    <button type="submit"
            class="btn">

        Search Available Rooms

    </button>

</form>

<div class="back-link">

    <a href="${pageContext.request.contextPath}/RoomsServlet">

        ← Back to Rooms

    </a>

</div>

</div>

</div>

<script>

const today =
    new Date()
        .toISOString()
        .split("T")[0];

document.getElementById(
        "checkIn").min = today;

document.getElementById(
        "checkOut").min = today;

document.getElementById(
        "checkIn")
        .addEventListener(
            "change",
            function() {

    document.getElementById(
            "checkOut").min =
            this.value;
});

</script>
<jsp:include page="../shared/Footer.jspf" />
</body>
</html>