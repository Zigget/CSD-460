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
        ${attraction.attractionName}
    </title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/attraction-details.css">

</head>

<body>

<div class="hero-image">

    <c:choose>

        <c:when test="${not empty attraction.imageUrl}">

            <img src="${attraction.imageUrl}"
                 alt="${attraction.attractionName}">

        </c:when>

        <c:otherwise>

            <img src="${pageContext.request.contextPath}/images/default-attraction.jpg"
                 alt="Attraction Image">

        </c:otherwise>

    </c:choose>

</div>

<div class="content">

    <div class="title-section">

        <h1>
            ${attraction.attractionName}
        </h1>

        <c:if test="${attraction.featured}">

            <span class="featured-badge">
                Featured Attraction
            </span>

        </c:if>

    </div>

    <p class="description">

        ${attraction.description}

    </p>

    <div class="info-grid">

        <div class="info-card">

            <strong>Category</strong>

            <p>${attraction.category}</p>

        </div>

        <div class="info-card">

            <strong>Location</strong>

            <p>${attraction.location}</p>

        </div>

        <div class="info-card">

            <strong>Duration</strong>

            <p>${attraction.duration}</p>

        </div>

        <div class="info-card">

            <strong>Operating Hours</strong>

            <p>${attraction.operatingHours}</p>

        </div>

        <div class="info-card">

            <strong>Distance From Lodge</strong>

            <p>${attraction.distanceFromLodge} Miles</p>

        </div>

        <div class="info-card">

            <strong>Admission Price</strong>

            <p>$${attraction.admissionPrice}</p>

        </div>

    </div>

    <c:if test="${not empty attraction.websiteUrl}">

        <div class="website-link">

            <a href="${attraction.websiteUrl}"
               target="_blank">

                Visit Attraction Website

            </a>

        </div>

    </c:if>

    <section class="booking-section">

        <h2>Book Excursion</h2>

        <form action="${pageContext.request.contextPath}/bookExcursion"
              method="post">

            <input type="hidden"
                   name="attractionId"
                   value="${attraction.attractionId}">

            <label for="reservationId">
                Reservation
            </label>

            <select id="reservationId"
                    name="reservationId"
                    required>

                <c:forEach var="reservation"
                           items="${reservations}">

                    <option value="${reservation.reservationId}">
                        Reservation #${reservation.reservationId}
                    </option>

                </c:forEach>

            </select>

            <label for="excursionDate">
                Excursion Date
            </label>

            <input type="date"
                   id="excursionDate"
                   name="excursionDate"
                   required>

            <label for="guestCount">
                Number of Guests
            </label>

            <input type="number"
                   id="guestCount"
                   name="guestCount"
                   min="1"
                   required>

            <label for="totalCost">
                Total Cost
            </label>

            <input type="number"
                   id="totalCost"
                   name="totalCost"
                   step="0.01"
                   min="0"
                   required>

            <button type="submit">
                Book Excursion
            </button>

        </form>

    </section>

    <section class="reviews-section">

        <h2>
            Guest Reviews
        </h2>

        <div class="average-rating">

            Average Rating:
            ${averageRating}

            / 5

        </div>

        <c:choose>

            <c:when test="${empty reviews}">

                <p>
                    No reviews have been submitted yet.
                </p>

            </c:when>

            <c:otherwise>

                <c:forEach var="review"
                           items="${reviews}">

                    <div class="review-card">

                        <h4>
                            ${review.customerName}
                        </h4>

                        <p>

                            <strong>Rating:</strong>

                            ${review.rating}/5

                        </p>

                        <p>

                            ${review.reviewText}

                        </p>

                    </div>

                </c:forEach>

            </c:otherwise>

        </c:choose>

    </section>

    <section class="review-form-section">

        <h2>
            Submit a Review
        </h2>

        <form action="${pageContext.request.contextPath}/submitReview"
              method="post">

            <input type="hidden"
                   name="attractionId"
                   value="${attraction.attractionId}">

            <label for="rating">
                Rating
            </label>

            <select id="rating"
                    name="rating">

                <option value="5">5 - Excellent</option>
                <option value="4">4 - Very Good</option>
                <option value="3">3 - Good</option>
                <option value="2">2 - Fair</option>
                <option value="1">1 - Poor</option>

            </select>

            <label for="reviewText">
                Review
            </label>

            <textarea id="reviewText"
                      name="reviewText"
                      rows="5"
                      required></textarea>

            <button type="submit">
                Submit Review
            </button>

        </form>

    </section>

    <div class="navigation-links">

        <a href="${pageContext.request.contextPath}/attractions"
           class="back-button">

            Back to Attractions

        </a>

    </div>

</div>

</body>
</html>