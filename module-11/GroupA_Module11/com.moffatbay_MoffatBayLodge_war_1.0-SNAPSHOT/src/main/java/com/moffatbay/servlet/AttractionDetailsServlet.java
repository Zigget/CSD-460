package com.moffatbay.servlet;

import com.moffatbay.bean.Attraction;
import com.moffatbay.dao.AttractionDAO;
import com.moffatbay.dao.AttractionReviewDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/attraction-details")
public class AttractionDetailsServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AttractionDAO attractionDAO =
            new AttractionDAO();

    private final AttractionReviewDAO reviewDAO =
            new AttractionReviewDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int attractionId =
                    Integer.parseInt(
                            request.getParameter("id"));

            Attraction attraction =
                    attractionDAO.getAttractionById(
                            attractionId);

            if (attraction == null) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/attractions");

                return;
            }

            request.setAttribute(
                    "attraction",
                    attraction);

            request.setAttribute(
                    "reviews",
                    reviewDAO.getReviewsByAttraction(
                            attractionId));

            request.setAttribute(
                    "averageRating",
                    reviewDAO.getAverageRating(
                            attractionId));

            request.getRequestDispatcher(
                    "/attraction-details.jsp")
                    .forward(
                            request,
                            response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/attractions");
        }
    }
}