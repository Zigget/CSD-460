<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Application Error</title>
</head>
<body>

    <h1>Application Error</h1>

    <p style="color:red;">
        ${errorMessage}
    </p>

    <h3>Technical Details</h3>

    <p>
        ${exceptionMessage}
    </p>

    <hr>

    <a href="${pageContext.request.contextPath}/RoomsServlet">
        Return to Rooms
    </a>

</body>
</html>