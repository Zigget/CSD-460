<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Complete Your Reservation</title>

<style>

body{
    font-family:Arial,sans-serif;
    background:#f4f6f9;
    margin:0;
}

.container{
    width:90%;
    max-width:1000px;
    margin:30px auto;
}

.card{
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,.1);
}

.page-title{
    text-align:center;
    color:#003366;
}

.room-title{
    color:#006699;
}

.form-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
}

input,
select,
textarea{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
    box-sizing:border-box;
}

.row{
    display:flex;
    gap:20px;
}

.col{
    flex:1;
}

.error-box{
    background:#ffebee;
    color:#c62828;
    padding:15px;
    border-radius:5px;
    margin-bottom:20px;
}

.summary-box{
    background:#f8f9fa;
    padding:15px;
    border-radius:5px;
    margin-top:20px;
}

.summary-row{
    display:flex;
    justify-content:space-between;
    margin-bottom:8px;
}

.total{
    font-size:22px;
    font-weight:bold;
    color:#006699;
}

.btn{
    background:#006699;
    color:white;
    border:none;
    padding:14px 25px;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

.btn:hover{
    background:#004466;
}

@media(max-width:768px){

    .row{
        flex-direction:column;
    }
}

</style>

</head>

<body>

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

    <div class="card">

        <h2 class="room-title">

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

        <p>

            Nightly Rate:
            $${room.pricePerNight}

        </p>

        <hr>

        <form action="${pageContext.request.contextPath}/ReservationServlet"
              method="post">

            <input type="hidden"
                   name="roomId"
                   value="${room.roomId}">

            <input type="hidden"
                   name="guestCount"
                   id="guestCount"
                   value="1">

            <div class="row">

                <div class="col">

                    <label>

                        Check-In Date

                    </label>

                    <input type="date"
                           id="checkIn"
                           name="checkIn"
                           required>

                </div>

                <div class="col">

                    <label>

                        Check-Out Date

                    </label>

                    <input type="date"
                           id="checkOut"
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

            <div class="summary-box">

                <div class="summary-row">

                    <span>

                        Total Nights

                    </span>

                    <span id="nightCount">

                        0

                    </span>

                </div>

                <div class="summary-row total">

                    <span>

                        Estimated Total

                    </span>

                    <span id="totalDisplay">

                        $0.00

                    </span>

                </div>

            </div>

            <br>

            <button type="submit"
                    class="btn">

                Continue to Reservation Summary

            </button>

        </form>

    </div>

</c:otherwise>

</c:choose>

</div>

<script>

document.addEventListener(
        "DOMContentLoaded",
        function () {

    const today =
            new Date()
                    .toISOString()
                    .split("T")[0];

    const checkIn =
            document.getElementById(
                    "checkIn");

    const checkOut =
            document.getElementById(
                    "checkOut");

    const adults =
            document.getElementById(
                    "adultCount");

    const children =
            document.getElementById(
                    "childCount");

    checkIn.min = today;
    checkOut.min = today;

    const nightlyRate =
            ${room.pricePerNight};

    function updateSummary(){

        const adultCount =
                parseInt(adults.value);

        const childCount =
                parseInt(children.value);

        document.getElementById(
                "guestCount").value =
                adultCount + childCount;

        if(checkIn.value && checkOut.value){

            let start =
                    new Date(
                            checkIn.value);

            let end =
                    new Date(
                            checkOut.value);

            let diff =
                    end - start;

            let nights =
                    diff /
                    (1000 * 60 * 60 * 24);

            if(nights > 0){

                document.getElementById(
                        "nightCount").innerHTML =
                        nights;

                let total =
                        nights * nightlyRate;

                document.getElementById(
                        "totalDisplay").innerHTML =
                        "$" +
                        total.toFixed(2);

            } else {

                document.getElementById(
                        "nightCount").innerHTML =
                        "0";

                document.getElementById(
                        "totalDisplay").innerHTML =
                        "$0.00";
            }
        }
    }

    checkIn.addEventListener(
            "change",
            function () {

        checkOut.min =
                this.value;

        if(checkOut.value &&
           checkOut.value < this.value){

            checkOut.value =
                    this.value;
        }

        updateSummary();
    });

    checkOut.addEventListener(
            "change",
            updateSummary);

    adults.addEventListener(
            "change",
            updateSummary);

    children.addEventListener(
            "change",
            updateSummary);
});

</script>

</body>
</html>
