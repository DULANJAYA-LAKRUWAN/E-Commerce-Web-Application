package com.ecommerce.servlet;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        long productCount = productDAO.getSearchCount("", 0);
        List<Order> allOrders = orderDAO.getAllOrders();
        
        double totalRevenue = 0;
        if (allOrders != null) {
            for (Order order : allOrders) {
                totalRevenue += order.getTotalAmount();
            }
        }

        request.setAttribute("productCount", productCount);
        request.setAttribute("orderCount", allOrders != null ? allOrders.size() : 0);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentOrders", allOrders);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}
