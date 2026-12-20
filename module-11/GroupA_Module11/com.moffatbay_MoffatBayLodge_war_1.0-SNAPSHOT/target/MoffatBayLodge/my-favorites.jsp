<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        My Favorite Attractions
    </title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/favorites.css">

</head>

<body>

<div class="page-header">

    <h1>
        My Favorite Attractions
    </h1>

    <p>
        Save attractions for future visits and quickly access
        experiences you would like to enjoy during your stay.
    </p>

</div>

<c:choose>

    <c:when test="${empty favorites}">

        <div class="empty-state">

            <h2>
                No Saved Attractions
            </h2>

            <p>
                You have not added any attractions to your favorites yet.
            </p>

            <a class="browse-button"
               href="${pageContext.request.contextPath}/attractions">

                Browse Attractions

            </a>

        </div>

    </c:when>

    <c:otherwise>

        <div class="favorites-grid">

            <c:forEach var="favorite"
                       items="${favorites}">

                <div class="favorite-card">

                    <div class="image-container">

                        <c:choose>

                            <c:when test="${not empty favorite.imageUrl}">

                                <img src="${favorite.imageUrl}"
                                     alt="${favorite.attractionName}">

                            </c:when>

                            <c:otherwise>

                                <img src="${pageContext.request.contextPath}/images/default-attraction.jpg"
                                     alt="Attraction Image">

                            </c:otherwise>

                        </c:choose>

                    </div>

                    <div class="card-content">

                        <h3>
                            ${favorite.attractionName}
                        </h3>

                        <p class="saved-date">

                            Saved:
                            ${favorite.createdAt}

                        </p>

                        <div class="button-group">

                            <a class="details-button"
                               href="${pageContext.request.contextPath}/attraction-details?id=${favorite.attractionId}">

                                View Details

                            </a>

                            <form action="${pageContext.request.contextPath}/removeFavorite"
                                  method="post">

                                <input type="hidden"
                                       name="favoriteId"
                                       value="${favorite.favoriteId}">

                                <button type="submit"
                                        class="remove-button">

                                    Remove

                                </button>

                            </form>

                        </div>

                    </div>

                </div>

            </c:forEach>

        </div>

    </c:otherwise>

</c:choose>

<div class="navigation-section">

    <a class="back-button"
       href="${pageContext.request.contextPath}/attractions">

        Back to Attractions

    </a>

    <a class="back-button"
       href="${pageContext.request.contextPath}/dashboard.jsp">

        Return to Dashboard

    </a>

</div>

</body>

</html>