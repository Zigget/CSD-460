package com.moffatbay.servlet;

import com.moffatbay.bean.Attraction;
import com.moffatbay.dao.AttractionDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/edit-attraction")
public class EditAttractionServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AttractionDAO dao =
            new AttractionDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,
                   IOException {

        try {

            String id =
                    request.getParameter("id");

            if (id == null || id.isBlank()) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin-attractions");

                return;
            }

            int attractionId =
                    Integer.parseInt(id);

            Attraction attraction =
                    dao.getAttractionById(
                            attractionId);

            if (attraction == null) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin-attractions");

                return;
            }

            request.setAttribute(
                    "attraction",
                    attraction);

            request.getRequestDispatcher(
                    "/edit-attraction.jsp")
                    .forward(
                            request,
                            response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin-attractions");
        }
    }
}