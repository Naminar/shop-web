package com.shop.servlet;

import com.shop.beans.User;
import com.shop.dao.UserDAO;
import com.shop.dao.UserDAOImpl;
import com.shop.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


@WebServlet("/auth/*")
public class AuthServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getPathInfo();
        if (path == null) path = "";
        switch (path) {
            case "/register": handleRegister(req, resp); break;
            case "/login":    handleLogin(req, resp);    break;
            default: resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String path = req.getPathInfo();
        if ("/logout".equals(path)) {
            req.getSession().invalidate();
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // ── private handlers ────────────────────────────────────────────────────

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String username = req.getParameter("username");
        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        if (isBlank(username) || isBlank(email) || isBlank(password)) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=empty");
            return;
        }
        if (password.length() < 6) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=short_password");
            return;
        }

        User user = new User();
        user.setUsername(username.trim());
        user.setEmail(email.trim().toLowerCase());
        user.setPassword(PasswordUtil.hash(password));

        if (userDAO.register(user)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?registered=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=email_exists");
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        if (isBlank(email) || isBlank(password)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=empty");
            return;
        }

        User user = userDAO.findByEmail(email.trim().toLowerCase());
        if (user != null && PasswordUtil.verify(password, user.getPassword())) {
            HttpSession session = req.getSession(true);
            session.setAttribute("currentUser", user);
            resp.sendRedirect(req.getContextPath() + "/products");
        } else {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?error=invalid");
        }
    }

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}
