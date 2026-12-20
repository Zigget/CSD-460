package com.moffatbay.servlet;

import com.moffatbay.bean.Attraction;
import com.moffatbay.dao.AttractionDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin-attractions")
public class AdminAttractionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AttractionDAO dao =
            new AttractionDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "attractions",
                dao.getAllAttractions());

        request.getRequestDispatcher(
                "/admin-attractions.jsp")
                .forward(
                        request,
                        response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        try {

            String action =
                    request.getParameter("action");

            if ("add".equals(action)) {

                dao.insertAttraction(
                        buildAttraction(request));

            } else if ("update".equals(action)) {

                dao.updateAttraction(
                        buildAttraction(request));

            } else if ("delete".equals(action)) {

                String attractionId =
                        request.getParameter("id");

                if (attractionId != null
                        && !attractionId.isBlank()) {

                    dao.deleteAttraction(
                            Integer.parseInt(
                                    attractionId));
                }
            }

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-attractions");

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-attractions");
        }
    }

    private Attraction buildAttraction(
            HttpServletRequest request) {

        Attraction attraction =
                new Attraction();

        String attractionId =
                request.getParameter(
                        "attractionId");

        if (attractionId != null
                && !attractionId.isBlank()) {

            attraction.setAttractionId(
                    Integer.parseInt(
                            attractionId));
        }

        attraction.setAttractionName(
                request.getParameter(
                        "attractionName"));

        attraction.setDescription(
                request.getParameter(
                        "description"));

        attraction.setLocation(
                request.getParameter(
                        "location"));

        attraction.setAttractionType(
                request.getParameter(
                        "attractionType"));

        attraction.setWebsiteUrl(
                request.getParameter(
                        "websiteUrl"));

        attraction.setImageUrl(
                request.getParameter(
                        "imageUrl"));

        String distance =
                request.getParameter(
                        "distance");

        if (distance != null
                && !distance.isBlank()) {

            attraction.setDistanceFromLodge(
                    Double.parseDouble(
                            distance));
        }

        attraction.setCategory(
                request.getParameter(
                        "category"));

        attraction.setDuration(
                request.getParameter(
                        "duration"));

        attraction.setOperatingHours(
                request.getParameter(
                        "operatingHours"));

        String admissionPrice =
                request.getParameter(
                        "admissionPrice");

        if (admissionPrice != null
                && !admissionPrice.isBlank()) {

            attraction.setAdmissionPrice(
                    Double.parseDouble(
                            admissionPrice));
        }

        attraction.setFeatured(
                request.getParameter(
                        "featured") != null);

        return attraction;
    }
}