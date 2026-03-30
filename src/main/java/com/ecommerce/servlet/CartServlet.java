package com.ecommerce.servlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Cart;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "view";

        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        switch (action) {
            case "add":
                String idParamAdd = request.getParameter("id");
                if (idParamAdd != null && !idParamAdd.isEmpty()) {
                    int productId = Integer.parseInt(idParamAdd);
                    Product product = productDAO.getProductById(productId);
                    if (product != null) {
                        cart.addItem(product, 1);
                    }
                }
                response.sendRedirect("cart");
                return;
            case "remove":
                String idParamRemove = request.getParameter("id");
                if (idParamRemove != null && !idParamRemove.isEmpty()) {
                    cart.removeItem(Integer.parseInt(idParamRemove));
                }
                response.sendRedirect("cart");
                return;
            case "update":
                String idParamUpdate = request.getParameter("id");
                String qtyParam = request.getParameter("quantity");
                if (idParamUpdate != null && qtyParam != null) {
                    try {
                        int updateItemId = Integer.parseInt(idParamUpdate);
                        int quantity = Integer.parseInt(qtyParam);
                        cart.updateQuantity(updateItemId, quantity);
                    } catch (NumberFormatException e) { /* Log or handle */ }
                }
                response.sendRedirect("cart");
                return;
            default:
                request.getRequestDispatcher("cart.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
