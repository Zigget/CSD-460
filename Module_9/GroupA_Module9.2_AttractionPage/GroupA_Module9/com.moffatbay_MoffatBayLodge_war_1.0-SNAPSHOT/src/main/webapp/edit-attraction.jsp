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

    <title>Edit Attraction</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-attractions.css">

</head>

<body>

<div class="admin-container">

    <div class="page-header">

        <h1>Edit Attraction</h1>

        <p>
            Update attraction details available to
            Moffat Bay Lodge guests.
        </p>

    </div>

    <div class="form-card">

        <form action="${pageContext.request.contextPath}/admin-attractions"
              method="post">

            <input type="hidden"
                   name="action"
                   value="update">

            <input type="hidden"
                   name="attractionId"
                   value="${attraction.attractionId}">

            <div class="form-group">

                <label for="attractionName">
                    Attraction Name
                </label>

                <input type="text"
                       id="attractionName"
                       name="attractionName"
                       value="${attraction.attractionName}"
                       required>

            </div>

            <div class="form-group">

                <label for="description">
                    Description
                </label>

                <textarea id="description"
                          name="description"
                          rows="5"
                          required>${attraction.description}</textarea>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="location">
                        Location
                    </label>

                    <input type="text"
                           id="location"
                           name="location"
                           value="${attraction.location}">

                </div>

                <div class="form-group">

                    <label for="category">
                        Category
                    </label>

                    <input type="text"
                           id="category"
                           name="category"
                           value="${attraction.category}">

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="attractionType">
                        Attraction Type
                    </label>

                    <input type="text"
                           id="attractionType"
                           name="attractionType"
                           value="${attraction.attractionType}">

                </div>

                <div class="form-group">

                    <label for="duration">
                        Duration
                    </label>

                    <input type="text"
                           id="duration"
                           name="duration"
                           value="${attraction.duration}">

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="operatingHours">
                        Operating Hours
                    </label>

                    <input type="text"
                           id="operatingHours"
                           name="operatingHours"
                           value="${attraction.operatingHours}">

                </div>

                <div class="form-group">

                    <label for="distance">
                        Distance From Lodge (Miles)
                    </label>

                    <input type="number"
                           step="0.1"
                           min="0"
                           id="distance"
                           name="distance"
                           value="${attraction.distanceFromLodge}">

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="admissionPrice">
                        Admission Price
                    </label>

                    <input type="number"
                           step="0.01"
                           min="0"
                           id="admissionPrice"
                           name="admissionPrice"
                           value="${attraction.admissionPrice}">

                </div>

                <div class="form-group">

                    <label for="websiteUrl">
                        Website URL
                    </label>

                    <input type="url"
                           id="websiteUrl"
                           name="websiteUrl"
                           value="${attraction.websiteUrl}">

                </div>

            </div>

            <div class="form-group">

                <label for="imageUrl">
                    Image URL
                </label>

                <input type="text"
                       id="imageUrl"
                       name="imageUrl"
                       value="${attraction.imageUrl}">

            </div>

            <div class="form-group checkbox-group">

                <input type="checkbox"
                       id="featured"
                       name="featured"
                       <c:if test="${attraction.featured}">
                           checked="checked"
                       </c:if>>

                <label for="featured">
                    Featured Attraction
                </label>

            </div>

            <div class="button-row">

                <button type="submit"
                        class="save-btn">

                    Update Attraction

                </button>

                <a href="${pageContext.request.contextPath}/admin-attractions"
                   class="cancel-btn">

                    Cancel

                </a>

            </div>

        </form>

    </div>

</div>

</body>

</html>