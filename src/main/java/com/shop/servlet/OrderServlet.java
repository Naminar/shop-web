package com.shop.servlet;

import com.shop.beans.User;
import com.shop.dao.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;


@WebServlet("/orders/*")
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAOImpl();
    private final CartDAO  cartDAO  = new CartDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = getUser(req, resp);
        if (user == null) return;

        String path = req.getPathInfo();
        if (path == null) path = "";
        switch (path) {
            case "":
            case "/":
                showHistory(req, resp, user);
                break;
            case "/details":
                showDetails(req, resp, user);
                break;
            default:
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
        if ("/checkout".equals(path)) {
            checkout(req, resp, user);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // ── handlers ────────────────────────────────────────────────────────────

    private void showHistory(HttpServletRequest req, HttpServletResponse resp, User user)
            throws ServletException, IOException {
        req.setAttribute("orders",    orderDAO.findByUser(user.getId()));
        req.setAttribute("cartCount", cartDAO.countItems(user.getId()));
        req.getRequestDispatcher("/WEB-INF/views/orders.jsp").forward(req, resp);
    }

    private void showDetails(HttpServletRequest req, HttpServletResponse resp, User user)
            throws ServletException, IOException {
        int orderId = parseInt(req.getParameter("id"), 0);
        var order = orderDAO.findById(orderId);
        if (order == null || order.getUserId() != user.getId()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        req.setAttribute("order",      order);
        req.setAttribute("orderItems", orderDAO.findItemsByOrder(orderId));
        req.setAttribute("cartCount",  cartDAO.countItems(user.getId()));
        req.getRequestDispatcher("/WEB-INF/views/order-details.jsp").forward(req, resp);
    }

    private void checkout(HttpServletRequest req, HttpServletResponse resp, User user)
            throws IOException {
        var items = cartDAO.findByUser(user.getId());
        if (items.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart?error=empty");
            return;
        }
        String address = req.getParameter("address");
        if (address == null || address.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart?error=no_address");
            return;
        }

        int orderId = orderDAO.createOrder(user.getId(), address.trim(), items);
        if (orderId > 0) {
            cartDAO.clear(user.getId());
            resp.sendRedirect(req.getContextPath() + "/orders/details?id=" + orderId + "&success=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/cart?error=order_failed");
        }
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
