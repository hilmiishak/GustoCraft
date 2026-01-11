package com.gustocraft.servlet;

import com.gustocraft.dao.RecipeDAO;
import com.gustocraft.model.Recipe;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

// This handles the root URL "/" and "/home"
@WebServlet(urlPatterns = {"/home", ""}) 
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RecipeDAO recipeDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.recipeDAO = new RecipeDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Fetch Top 3 Featured Recipes (Most viewed/rated)
        // Note: You might need to check if getFeaturedRecipes exists in your DAO, 
        // if not, use getPopularRecipes(3)
        List<Recipe> featuredRecipes = recipeDAO.getPopularRecipes(3);
        
        // 2. Send data to JSP
        request.setAttribute("featuredRecipes", featuredRecipes);
        
        // 3. Forward to the page
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}