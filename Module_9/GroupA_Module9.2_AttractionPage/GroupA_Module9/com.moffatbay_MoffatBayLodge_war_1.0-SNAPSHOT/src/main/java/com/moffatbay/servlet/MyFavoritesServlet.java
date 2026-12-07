package com.moffatbay.servlet;

import com.moffatbay.dao.FavoriteDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/my-favorites")
public class MyFavoritesServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final FavoriteDAO favoriteDAO =
            new FavoriteDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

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

        int customerId =
                (Integer) session.getAttribute(
                        "customerId");

        request.setAttribute(
                "favorites",
                favoriteDAO.getUserFavorites(
                        customerId));

        request.getRequestDispatcher(
                "/my-favorites.jsp")
                .forward(
                        request,
                        response);
    }
}