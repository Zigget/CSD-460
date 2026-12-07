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
        Moffat Bay Lodge - Attraction Administration
    </title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-attractions.css">

</head>

<body>

<div class="admin-container">

    <div class="page-header">

        <h1>Attraction Management</h1>

        <p>
            Add, edit, and manage attraction information
            available to Moffat Bay Lodge guests.
        </p>

    </div>

    <!-- ADD NEW ATTRACTION -->

    <div class="form-card">

        <h2>Add New Attraction</h2>

        <form action="${pageContext.request.contextPath}/admin-attractions"
              method="post">

            <input type="hidden"
                   name="action"
                   value="add">

            <div class="form-group">

                <label for="attractionName">
                    Attraction Name
                </label>

                <input type="text"
                       id="attractionName"
                       name="attractionName"
                       required>

            </div>

            <div class="form-group">

                <label for="description">
                    Description
                </label>

                <textarea id="description"
                          name="description"
                          rows="5"
                          required></textarea>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="location">
                        Location
                    </label>

                    <input type="text"
                           id="location"
                           name="location">

                </div>

                <div class="form-group">

                    <label for="category">
                        Category
                    </label>

                    <input type="text"
                           id="category"
                           name="category">

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="attractionType">
                        Attraction Type
                    </label>

                    <input type="text"
                           id="attractionType"
                           name="attractionType">

                </div>

                <div class="form-group">

                    <label for="duration">
                        Duration
                    </label>

                    <input type="text"
                           id="duration"
                           name="duration">

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="operatingHours">
                        Operating Hours
                    </label>

                    <input type="text"
                           id="operatingHours"
                           name="operatingHours">

                </div>

                <div class="form-group">

                    <label for="distance">
                        Distance From Lodge (Miles)
                    </label>

                    <input type="number"
                           step="0.1"
                           min="0"
                           id="distance"
                           name="distance">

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
                           name="admissionPrice">

                </div>

                <div class="form-group">

                    <label for="websiteUrl">
                        Website URL
                    </label>

                    <input type="url"
                           id="websiteUrl"
                           name="websiteUrl">

                </div>

            </div>

            <div class="form-group">

                <label for="imageUrl">
                    Image URL
                </label>

                <input type="text"
                       id="imageUrl"
                       name="imageUrl">

            </div>

            <div class="form-group checkbox-group">

                <input type="checkbox"
                       id="featured"
                       name="featured">

                <label for="featured">
                    Featured Attraction
                </label>

            </div>

            <button type="submit"
                    class="save-btn">

                Add Attraction

            </button>

        </form>

    </div>

    <!-- ATTRACTIONS TABLE -->

    <div class="table-card">

        <h2>Current Attractions</h2>

        <table>

            <thead>

            <tr>

                <th>ID</th>
                <th>Name</th>
                <th>Category</th>
                <th>Distance</th>
                <th>Price</th>
                <th>Featured</th>
                <th>Actions</th>

            </tr>

            </thead>

            <tbody>

            <c:choose>

                <c:when test="${empty attractions}">

                    <tr>

                        <td colspan="7">

                            No attractions found.

                        </td>

                    </tr>

                </c:when>

                <c:otherwise>

                    <c:forEach var="a"
                               items="${attractions}">

                        <tr>

                            <td>
                                ${a.attractionId}
                            </td>

                            <td>
                                ${a.attractionName}
                            </td>

                            <td>
                                ${a.category}
                            </td>

                            <td>
                                ${a.distanceFromLodge}
                            </td>

                            <td>
                                $${a.admissionPrice}
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${a.featured}">
                                        Yes
                                    </c:when>

                                    <c:otherwise>
                                        No
                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td class="action-column">

                                <a class="edit-btn"
                                   href="${pageContext.request.contextPath}/edit-attraction?id=${a.attractionId}">

                                    Edit

                                </a>

                                <form action="${pageContext.request.contextPath}/admin-attractions"
                                      method="post"
                                      style="display:inline;">

                                    <input type="hidden"
                                           name="action"
                                           value="delete">

                                    <input type="hidden"
                                           name="id"
                                           value="${a.attractionId}">

                                    <button type="submit"
                                            class="delete-btn"
                                            onclick="return confirm('Delete this attraction?');">

                                        Delete

                                    </button>

                                </form>

                            </td>

                        </tr>

                    </c:forEach>

                </c:otherwise>

            </c:choose>

            </tbody>

        </table>

    </div>

    <div class="navigation-links">

        <a href="${pageContext.request.contextPath}/dashboard.jsp"
           class="back-link">

            Return to Dashboard

        </a>

        <a href="${pageContext.request.contextPath}/attractions"
           class="back-link">

            View Public Attractions

        </a>

    </div>

</div>

</body>

</html>