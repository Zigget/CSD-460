package com.moffatbay.servlet;

import com.moffatbay.dao.FavoriteDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/favorite")
public class FavoriteServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final FavoriteDAO favoriteDAO =
            new FavoriteDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null
                || session.getAttribute(
                        "customerId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.jsp");

            return;
        }

        try {

            int customerId =
                    (Integer) session.getAttribute(
                            "customerId");

            int attractionId =
                    Integer.parseInt(
                            request.getParameter(
                                    "attractionId"));

            favoriteDAO.addFavorite(
                    customerId,
                    attractionId);

        } catch (Exception e) {

            e.printStackTrace();
        }

        response.sendRedirect(
                request.getContextPath()
                + "/my-favorites");
    }
}