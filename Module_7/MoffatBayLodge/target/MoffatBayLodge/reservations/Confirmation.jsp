<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<h1>
Reservation Confirmed
</h1>

<h3>
Confirmation Number:
MBL-${reservation.reservationId}
</h3>

<p>
Check In: ${reservation.checkInDate}
</p>

<p>
Check Out: ${reservation.checkOutDate}
</p>

<p>
Total Cost: $<fmt:formatNumber value="${reservation.totalCost}" pattern="#0.00" />
</p>