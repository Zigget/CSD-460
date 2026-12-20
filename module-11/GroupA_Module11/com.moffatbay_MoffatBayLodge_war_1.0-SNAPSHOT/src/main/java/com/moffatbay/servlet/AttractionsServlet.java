package com.moffatbay.servlet;

import com.moffatbay.dao.AttractionDAO;
import com.moffatbay.bean.Attraction;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/attractions")
public class AttractionsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AttractionDAO attractionDAO =
            new AttractionDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String category =
                request.getParameter("category");

        String keyword =
                request.getParameter("keyword");

        List<Attraction> attractions;

        if (keyword != null &&
            !keyword.trim().isEmpty()) {

            attractions =
                    attractionDAO.searchAttractions(
                            keyword.trim());

        } else if (category != null &&
                   !category.equalsIgnoreCase("all")) {

            attractions =
                    attractionDAO.getAttractionsByCategory(
                            category);

        } else {

            attractions =
                    attractionDAO.getAllAttractions();
        }

        request.setAttribute(
                "attractions",
                attractions);

        request.getRequestDispatcher(
                "/attractions.jsp")
                .forward(
                        request,
                        response);
    }
}