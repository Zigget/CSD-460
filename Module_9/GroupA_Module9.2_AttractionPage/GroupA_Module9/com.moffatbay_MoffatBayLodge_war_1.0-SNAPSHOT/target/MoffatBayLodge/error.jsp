<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Application Error</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
        }

        .error-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,.1);
        }

        h1 {
            color: #c62828;
            margin-top: 0;
        }

        .error-message {
            color: #c62828;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .technical-details {
            margin-top: 20px;
            padding: 15px;
            background: #f8f9fa;
            border-left: 4px solid #006699;
            overflow-x: auto;
        }

        .technical-details h3 {
            margin-top: 0;
            color: #003366;
        }

        .exception-text {
            font-family: Consolas, Monaco, monospace;
            white-space: pre-wrap;
            word-break: break-word;
            color: #333;
        }

        .button {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 20px;
            background: #006699;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .button:hover {
            background: #004466;
        }

        .navigation {
            margin-top: 20px;
        }

        .navigation a {
            margin-right: 15px;
            text-decoration: none;
            color: #006699;
            font-weight: bold;
        }

        .navigation a:hover {
            text-decoration: underline;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="error-card">

        <h1>
            Application Error
        </h1>

        <p class="error-message">

            <c:choose>

                <c:when test="${not empty errorMessage}">
                    ${errorMessage}
                </c:when>

                <c:otherwise>
                    An unexpected error occurred.
                </c:otherwise>

            </c:choose>

        </p>

        <c:if test="${not empty exceptionMessage}">

            <div class="technical-details">

                <h3>
                    Technical Details
                </h3>

                <div class="exception-text">
${exceptionMessage}
                </div>

            </div>

        </c:if>

        <c:if test="${not empty stackTrace}">

            <div class="technical-details">

                <h3>
                    Stack Trace
                </h3>

                <div class="exception-text">
${stackTrace}
                </div>

            </div>

        </c:if>

        <div class="navigation">

            <a href="${pageContext.request.contextPath}/index.jsp">

                Return Home

            </a>

            <a href="${pageContext.request.contextPath}/RoomsServlet">

                Return to Rooms

            </a>

            <a href="${pageContext.request.contextPath}/MyReservationsServlet">

                My Reservations

            </a>

        </div>

    </div>

</div>

</body>
</html>