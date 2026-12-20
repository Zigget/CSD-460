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

    <title>Moffat Bay Lodge | Attractions</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/attractions.css">

</head>

<body>

<header class="hero">

    <div class="hero-content">

        <h1>Explore Moffat Bay</h1>

        <p>
            Discover breathtaking scenery, outdoor adventures,
            wildlife encounters, and memorable experiences
            surrounding Moffat Bay Lodge.
        </p>

    </div>

</header>

<section class="search-section">

    <form action="${pageContext.request.contextPath}/attractions"
          method="get"
          class="search-form">

        <input type="text"
               name="keyword"
               placeholder="Search attractions..."
               value="${param.keyword}">

        <select name="category">

            <option value="all">
                All Categories
            </option>

            <option value="Hiking"
                ${param.category == 'Hiking' ? 'selected' : ''}>
                Hiking
            </option>

            <option value="Wildlife"
                ${param.category == 'Wildlife' ? 'selected' : ''}>
                Wildlife
            </option>

            <option value="Water Activity"
    ${param.category == 'Water Activity' ? 'selected' : ''}>
    Water Activities
</option>

            <option value="Historical"
                ${param.category == 'Historical' ? 'selected' : ''}>
                Historical
            </option>

        </select>

        <button type="submit">
            Search
        </button>

    </form>

</section>

<section class="card-container">

    <c:choose>

        <c:when test="${empty attractions}">

            <div class="no-results">

                <h2>No Attractions Found</h2>

                <p>
                    No attractions matched your search criteria.
                </p>

            </div>

        </c:when>

        <c:otherwise>

            <c:forEach var="attraction"
                       items="${attractions}">

                <div class="card">

                   <div class="image-container">

    <c:choose>

        <c:when test="${attraction.attractionId == 1}">

            <img
                src="${pageContext.request.contextPath}/images/whale-watching.png"
                alt="Whale Watching"
                class="attraction-image">

        </c:when>

        <c:when test="${attraction.attractionId == 2}">

            <img
                src="${pageContext.request.contextPath}/images/hiking.png"
                alt="Rain Forest Hiking"
                class="attraction-image">

        </c:when>

        <c:when test="${attraction.attractionId == 3}">

            <img
                src="${pageContext.request.contextPath}/images/kayaking.png"
                alt="Sea Kayaking"
                class="attraction-image">

        </c:when>

        <c:otherwise>

            <img
                src="${pageContext.request.contextPath}/images/default-attraction.jpg"
                alt="Attraction Image"
                class="attraction-image">

        </c:otherwise>

    </c:choose>

</div>

                    <div class="card-body">

                        <c:if test="${attraction.featured}">

                            <span class="featured-badge">

                                Featured Attraction

                            </span>

                        </c:if>

                        <h2>
                            ${attraction.attractionName}
                        </h2>

                        <p class="description">

                            ${attraction.description}

                        </p>

                        <div class="details">

                            <p>

                                <strong>Category:</strong>

                                ${attraction.category}

                            </p>

                            <p>

                                <strong>Distance:</strong>

                                ${attraction.distanceFromLodge}
                                miles

                            </p>

                            <c:if test="${not empty attraction.duration}">

                                <p>

                                    <strong>Duration:</strong>

                                    ${attraction.duration}

                                </p>

                            </c:if>

                            <c:if test="${not empty attraction.operatingHours}">

                                <p>

                                    <strong>Hours:</strong>

                                    ${attraction.operatingHours}

                                </p>

                            </c:if>

                            <p>

                                <strong>Admission:</strong>

                                $${attraction.admissionPrice}

                            </p>

                        </div>

                        <div class="button-group">

                            <a class="details-button"
                               href="${pageContext.request.contextPath}/attraction-details?id=${attraction.attractionId}">

                                View Details

                            </a>

                            <form action="${pageContext.request.contextPath}/favorite"
                                  method="post">

                                <input type="hidden"
                                       name="attractionId"
                                       value="${attraction.attractionId}">

                                <button type="submit"
                                        class="favorite-button">

                                    Save to Favorites

                                </button>

                            </form>

                        </div>

                    </div>

                </div>

            </c:forEach>

        </c:otherwise>

    </c:choose>

</section>

<section class="navigation-section">

    <a href="${pageContext.request.contextPath}/index.jsp"
       class="home-button">

        Return to Home

    </a>

</section>

</body>

</html>