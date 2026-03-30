package com.ecommerce.util;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Category;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import java.io.IOException;
import java.util.List;

@WebFilter("/*")
public class CategoryFilter implements Filter {
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        // Load categories globally so they are available for the navbar search or any page
        List<Category> globalCategories = productDAO.getAllCategories();
        request.setAttribute("globalCategories", globalCategories);
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
