<%@ include file="../shared/MemberNavbar.jspf" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="container">
<c:choose>
    <c:when test="${room == null}">

        <div class="card">

            <h2>
                Room Not Found
            </h2>

            <p>
                Reservation information could not be loaded.
            </p>

            <a href="${pageContext.request.contextPath}/RoomsServlet">

                Return to Rooms

            </a>

        </div>

    </c:when>

<c:otherwise>

<h1 class="page-title">

    Complete Your Reservation

</h1>

<c:if test="${not empty errorMessage}">

    <div class="error-box">

        ${errorMessage}

    </div>

</c:if>

<div class="card room-summary">

    <h2>

        ${room.roomTypeName}

    </h2>

    <p>

        ${room.description}

    </p>

    <p>

        Room Number:
        ${room.roomNumber}

    </p>

    <p>

        View:
        ${room.viewType}

    </p>

    <p>

        Maximum Guests:
        ${room.maxGuests}

    </p>

    <div class="price">

        $<fmt:formatNumber value="${room.pricePerNight}" pattern="#0.00" />
        per night

    </div>

</div>

<form action="${pageContext.request.contextPath}/ReservationServlet"
      method="post">

    <input type="hidden"
           name="roomId"
           value="${room.roomId}">

    <input type="hidden"
           name="guestCount"
           id="guestCount"
           value="1">

    <input type="hidden"
           name="totalCost"
           id="totalCost"
           value="${room.pricePerNight}">

    <div class="card">

        <h2>
            Reservation Details
        </h2>

        <div class="row">

            <div class="col">

                <label>
                    Check-In Date
                </label>

                <input type="date"
                       name="checkIn"
                       required>

            </div>

            <div class="col">

                <label>
                    Check-Out Date
                </label>

                <input type="date"
                       name="checkOut"
                       required>

            </div>

        </div>

        <div class="row">

            <div class="col">

                <label>
                    Adults
                </label>

                <select id="adultCount">

                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>
                    <option value="4">4</option>

                </select>

            </div>

            <div class="col">

                <label>
                    Children
                </label>

                <select id="childCount">

                    <option value="0">0</option>
                    <option value="1">1</option>
                    <option value="2">2</option>
                    <option value="3">3</option>

                </select>

            </div>

        </div>

        <div class="form-group">

            <label>
                Special Requests
            </label>

            <textarea name="specialRequests"
                      rows="4"></textarea>

        </div>

        <button type="submit"
                class="btn">

            Continue to Reservation Summary

        </button>

    </div>

</form>

</c:otherwise>

</c:choose>

</div>

<script>

const adults =
        document.getElementById(
                "adultCount");

const children =
        document.getElementById(
                "childCount");

if(adults && children){

    function updateGuests(){

        let total =
                parseInt(adults.value)
                +
                parseInt(children.value);

        document.getElementById(
                "guestCount").value =
                total;
    }

    adults.addEventListener(
            "change",
            updateGuests);

    children.addEventListener(
            "change",
            updateGuests);
}

</script>
<jsp:include page="../shared/Footer.jspf" />
</body>
</html>