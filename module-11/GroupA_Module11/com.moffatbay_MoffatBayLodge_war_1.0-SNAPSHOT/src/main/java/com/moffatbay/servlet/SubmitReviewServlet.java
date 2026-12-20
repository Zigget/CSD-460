package com.moffatbay.servlet;

import com.moffatbay.bean.AttractionReview;
import com.moffatbay.dao.AttractionReviewDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/submitReview")
public class SubmitReviewServlet
        extends HttpServlet {

    private final AttractionReviewDAO reviewDAO =
            new AttractionReviewDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session =
                request.getSession(false);

        if(session == null ||
           session.getAttribute(
                   "customerId") == null) {

            response.sendRedirect(
                    "login.jsp");

            return;
        }

        AttractionReview review =
                new AttractionReview();

        review.setAttractionId(
                Integer.parseInt(
                        request.getParameter(
                                "attractionId")));

        review.setCustomerId(
                (Integer)session
                .getAttribute(
                        "customerId"));

        review.setRating(
                Integer.parseInt(
                        request.getParameter(
                                "rating")));

        review.setReviewText(
                request.getParameter(
                        "reviewText"));

        reviewDAO.addReview(review);

        response.sendRedirect(
                request.getContextPath()
                + "/attraction-details?id="
                + review.getAttractionId());
    }
}