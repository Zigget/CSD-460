<%@ include file="/MemberNavbar.jspf" %>
<h1>
Reservation Confirmed
</h1>

<h3>

Confirmation Number:

MBL-
${reservation.reservationId}

</h3>

<p>

Check In:
${reservation.checkInDate}

</p>

<p>

Check Out:
${reservation.checkOutDate}

</p>

<p>

Total Cost:
$${reservation.totalCost}

</p>