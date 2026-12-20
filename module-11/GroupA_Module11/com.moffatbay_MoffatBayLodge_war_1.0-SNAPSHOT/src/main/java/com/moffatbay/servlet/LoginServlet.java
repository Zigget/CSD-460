package com.moffatbay.servlet;

import com.moffatbay.bean.UserBean;
import com.moffatbay.dao.UserDAO;
import com.moffatbay.util.PasswordUtil;
import com.moffatbay.util.TokenGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe");

        try {

            // Validate input
            if (email == null
                    || email.trim().isEmpty()
                    || password == null
                    || password.trim().isEmpty()) {

                response.sendRedirect(
                        request.getContextPath()
                                + "/login.jsp?error=emptyfields");
                return;
            }

            // Find user
            UserBean user =
                    userDAO.findByEmail(email.trim());

            if (user == null) {

                response.sendRedirect(
                        request.getContextPath()
                                + "/login.jsp?error=invalid");

                return;
            }

            // Verify password
            boolean validPassword =
                    PasswordUtil.verifyPassword(
                            password,
                            user.getPasswordHash());

            if (!validPassword) {

                response.sendRedirect(
                        request.getContextPath()
                                + "/login.jsp?error=invalid");

                return;
            }

            // Create application session
            HttpSession session =
                    request.getSession(true);

            session.setMaxInactiveInterval(30 * 60);

            // Store complete user object
            session.setAttribute(
                    "loggedInUser",
                    user);

            /*
             * IMPORTANT
             * Required by MyReservationsServlet
             * and ReservationLookupServlet
             */
            session.setAttribute(
                    "customerId",
                    user.getCustomerId());

            session.setAttribute(
                    "customerEmail",
                    user.getEmail());

            session.setAttribute(
                    "customerFirstName",
                    user.getFirstName());

            session.setAttribute(
                    "customerLastName",
                    user.getLastName());

            // Generate secure session token
            String sessionToken =
                    TokenGenerator.generateToken();

            session.setAttribute(
                    "sessionToken",
                    sessionToken);

            /*
             * Save login session to database
             *
             * login_session table:
             * customer_id
             * login_time
             * session_token
             * ip_address
             * session_status
             */
            try {

                String ipAddress =
                        request.getRemoteAddr();

                userDAO.createLoginSession(
                        user.getCustomerId(),
                        sessionToken,
                        ipAddress);

            } catch (Exception ex) {

                ex.printStackTrace();
            }

            // Remember Me option
            if (rememberMe != null) {

                String rememberToken =
                        TokenGenerator.generateToken();

                boolean saved =
                        userDAO.saveRememberToken(
                                user.getEmail(),
                                rememberToken);

                if (saved) {

                    Cookie rememberCookie =
                            new Cookie(
                                    "rememberToken",
                                    rememberToken);

                    rememberCookie.setHttpOnly(true);
                    rememberCookie.setPath("/");
                    rememberCookie.setMaxAge(
                            60 * 60 * 24 * 30);

                    response.addCookie(
                            rememberCookie);
                }
            }

            // Redirect to home page
            response.sendRedirect(
                    request.getContextPath()
                            + "/index.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                            + "/login.jsp?error=system");
        }
    }
}