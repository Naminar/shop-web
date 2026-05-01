package com.shop.servlet;

import com.shop.dao.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


@WebServlet("/products/*")
public class ProductServlet extends HttpServlet {

    private final ProductDAO  productDAO  = new ProductDAOImpl();
    private final CategoryDAO categoryDAO = new CategoryDAOImpl();
    private final CartDAO     cartDAO     = new CartDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getPathInfo();
        if (path == null) path = "";

        req.setAttribute("categories", categoryDAO.findAll());

        setCartCount(req);

        switch (path) {
            case "":
            case "/":
                req.setAttribute("products", productDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(req, resp);
                break;
            case "/category":
                showByCategory(req, resp);
                break;
            case "/search":
                showSearch(req, resp);
                break;
            case "/details":
                showDetails(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    // ── handlers ────────────────────────────────────────────────────────────

    private void showByCategory(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int catId = parseId(req.getParameter("id"), 0);
        if (catId <= 0) { resp.sendRedirect(req.getContextPath() + "/products"); return; }
        req.setAttribute("products",        productDAO.findByCategory(catId));
        req.setAttribute("selectedCategory", categoryDAO.findById(catId));
        req.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(req, resp);
    }

    private void showSearch(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String q = req.getParameter("q");
        if (q == null) q = "";
        req.setAttribute("products",     productDAO.search(q.trim()));
        req.setAttribute("searchQuery",  q.trim());
        req.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(req, resp);
    }

    private void showDetails(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = parseId(req.getParameter("id"), 0);
        if (id <= 0) { resp.sendRedirect(req.getContextPath() + "/products"); return; }
        req.setAttribute("product", productDAO.findById(id));
        req.getRequestDispatcher("/WEB-INF/views/product-details.jsp").forward(req, resp);
    }

    // ── helpers ─────────────────────────────────────────────────────────────

    private void setCartCount(HttpServletRequest req) {
        var user = req.getSession(false) == null ? null :
                   req.getSession().getAttribute("currentUser");
        if (user instanceof com.shop.beans.User) {
            req.setAttribute("cartCount", cartDAO.countItems(((com.shop.beans.User) user).getId()));
        }
    }

    private static int parseId(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
