package com.shop.servlet;

import com.shop.beans.User;
import com.shop.dao.CartDAO;
import com.shop.dao.CartDAOImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


@WebServlet("/cart/*")
public class CartServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getUser(req, resp);
        if (user == null) return;

        String path = req.getPathInfo();
        if (path == null || path.equals("") || path.equals("/")) {
            showCart(req, resp, user);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = getUser(req, resp);
        if (user == null) return;

        String path = req.getPathInfo();
        if (path == null) path = "";
        switch (path) {
            case "/add":    addItem(req, resp, user);    break;
            case "/remove": removeItem(req, resp, user); break;
            default: resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // ── handlers ────────────────────────────────────────────────────────────

    private void showCart(HttpServletRequest req, HttpServletResponse resp, User user)
            throws ServletException, IOException {
        var items = cartDAO.findByUser(user.getId());
        double total = items.stream().mapToDouble(i -> i.getProduct().getPrice() * i.getQuantity()).sum();
        req.setAttribute("cartItems",  items);
        req.setAttribute("cartTotal",  total);
        req.setAttribute("cartCount",  cartDAO.countItems(user.getId()));
        req.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(req, resp);
    }

    private void addItem(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        int productId = parseInt(req.getParameter("productId"), 0);
        int quantity  = parseInt(req.getParameter("quantity"),  1);
        if (productId > 0 && quantity > 0) {
            cartDAO.addOrUpdate(user.getId(), productId, quantity);
        }
        String back = req.getParameter("back");
        resp.sendRedirect(req.getContextPath() + (back != null ? back : "/cart"));
    }

    private void removeItem(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        int productId = parseInt(req.getParameter("productId"), 0);
        if (productId > 0) {
            cartDAO.remove(user.getId(), productId);
        }
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    // ── helpers ─────────────────────────────────────────────────────────────

    private User getUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            Object u = session.getAttribute("currentUser");
            if (u instanceof User) return (User) u;
        }
        resp.sendRedirect(req.getContextPath() + "/login.jsp");
        return null;
    }

    private static int parseInt(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
