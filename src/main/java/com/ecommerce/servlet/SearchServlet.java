package com.ecommerce.servlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String query = request.getParameter("query");
        String categoryIdParam = request.getParameter("category");
        String pageParam = request.getParameter("page");

        // --- DISTINCTION UPGRADE: Robust Parameter Validation ---
        Integer categoryId = 0;
        try {
            if (categoryIdParam != null && !categoryIdParam.trim().isEmpty()) {
                categoryId = Integer.parseInt(categoryIdParam);
            }
        } catch (NumberFormatException e) { categoryId = 0; }

        int pageNumber = 1;
        try {
            if (pageParam != null && !pageParam.trim().isEmpty()) {
                pageNumber = Integer.parseInt(pageParam);
            }
        } catch (NumberFormatException e) { pageNumber = 1; }

        int pageSize = 4; 

        // Get total count first for bounds checking
        long totalProducts = productDAO.getSearchCount(query, categoryId);
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);

        // --- DISTINCTION UPGRADE: Pagination Bounds Checking ---
        if (pageNumber < 1) pageNumber = 1;
        if (pageNumber > totalPages && totalPages > 0) pageNumber = totalPages;

        List<Product> products = productDAO.searchProducts(query, categoryId, pageNumber, pageSize);

        request.setAttribute("products", products);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("currentPage", pageNumber);
        request.setAttribute("query", query);
        request.setAttribute("selectedCategory", categoryId);

        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
}
