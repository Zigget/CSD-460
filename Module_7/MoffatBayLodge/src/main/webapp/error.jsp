<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Error - Moffat Bay Lodge</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>
<%@ include file="/shared/GuestNavbar.jspf" %>
<div class="container">

<div class="card">

<h1 class="error">
Application Error
</h1>

<p>
${errorMessage}
</p>

<br>

<a href="${pageContext.request.contextPath}/RoomsServlet"
   class="btn">

    Return to Rooms

</a>

</div>

</div>
<jsp:include page="/shared/Footer.jspf" />
</body>
</html>