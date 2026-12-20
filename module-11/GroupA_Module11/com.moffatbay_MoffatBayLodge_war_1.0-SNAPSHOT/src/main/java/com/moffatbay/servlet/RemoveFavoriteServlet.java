package com.moffatbay.servlet;

import com.moffatbay.dao.FavoriteDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/removeFavorite")
public class RemoveFavoriteServlet
        extends HttpServlet {

    private final FavoriteDAO dao =
            new FavoriteDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        int favoriteId =
                Integer.parseInt(
                        request.getParameter(
                                "favoriteId"));

        dao.removeFavorite(
                favoriteId);

        response.sendRedirect(
                request.getContextPath()
                + "/my-favorites");
    }
}