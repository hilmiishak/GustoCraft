package com.gustocraft.servlet;

import com.gustocraft.dao.UserDAO;
import com.gustocraft.model.User;
import com.gustocraft.util.PasswordUtil;
import com.gustocraft.util.ValidationUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Authentication Servlet
 * Handles user login, logout, and registration
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
@WebServlet("/auth/*")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = extractAction(request.getPathInfo());

        switch (action) {
            case "register":
                request.getRequestDispatcher("/views/register.jsp").forward(request, response);
                break;
            case "login":
                request.getRequestDispatcher("/views/login.jsp").forward(request, response);
                break;
            case "logout":
                handleLogout(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = extractAction(request.getPathInfo());

        switch (action) {
            case "login":
                handleLogin(request, response);
                break;
            case "register":
                handleRegister(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    /**
     * Handle user login
     */
    private void handleLogin(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = ValidationUtil.cleanInput(request.getParameter("username"));
        String password = request.getParameter("password");

        // Validate inputs
        if (ValidationUtil.isEmpty(username) || ValidationUtil.isEmpty(password)) {
            request.setAttribute("error", "Username and password are required");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
            return;
        }

        // Check if user exists and password is correct
        User user = userDAO.getUserByUsername(username);
        System.out.println("DEBUG: Login attempt for user: " + username);
        System.out.println("DEBUG: User found: " + (user != null));
        if (user != null) {
            System.out.println("DEBUG: User active: " + user.isActive());
            System.out.println("DEBUG: Password hash from DB: " + user.getPasswordHash());
            boolean passwordMatch = PasswordUtil.checkPassword(password, user.getPasswordHash());
            System.out.println("DEBUG: Password match: " + passwordMatch);
        }
        if (user == null || !PasswordUtil.checkPassword(password, user.getPasswordHash())) {
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
            return;
        }

        // Check if user is active
        if (!user.isActive()) {
            request.setAttribute("error", "Your account has been deactivated");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
            return;
        }

        // Update last login
        userDAO.updateLastLogin(user.getUserId());

        // Create session
        HttpSession session = request.getSession();
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("username", user.getUsername());
        session.setAttribute("userRole", user.getRole());
        session.setAttribute("firstName", user.getFirstName());
        session.setMaxInactiveInterval(30 * 60); // 30 minutes

        // Log successful login
        System.out.println("User logged in: " + username);

        // Redirect to dashboard
        response.sendRedirect(request.getContextPath() + "/views/dashboard.jsp");
    }

    /**
     * Handle user registration
     */
    private void handleRegister(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = ValidationUtil.cleanInput(request.getParameter("username"));
        String email = ValidationUtil.cleanInput(request.getParameter("email"));
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String firstName = ValidationUtil.cleanInput(request.getParameter("firstName"));
        String lastName = ValidationUtil.cleanInput(request.getParameter("lastName"));

        // Validate inputs
        if (ValidationUtil.isEmpty(username) || ValidationUtil.isEmpty(email) || 
            ValidationUtil.isEmpty(password) || ValidationUtil.isEmpty(firstName) ||
            ValidationUtil.isEmpty(lastName)) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Validate email format
        if (!ValidationUtil.isValidEmail(email)) {
            request.setAttribute("error", "Invalid email format");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Validate username format
        if (!ValidationUtil.isValidUsername(username)) {
            request.setAttribute("error", "Username must be 3-20 characters (letters, numbers, underscore, dash)");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Check password match
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Check password strength
        if (!PasswordUtil.isStrongPassword(password)) {
            request.setAttribute("error", "Password must be at least 8 characters with uppercase, lowercase, number, and special character");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Check if username already exists
        if (userDAO.usernameExists(username)) {
            request.setAttribute("error", "Username already exists");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Check if email already exists
        if (userDAO.emailExists(email)) {
            request.setAttribute("error", "Email already registered");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
            return;
        }

        // Create new user
        User newUser = new User(username, email, firstName, lastName);
        newUser.setPasswordHash(PasswordUtil.hashPassword(password));
        newUser.setRole("USER");

        int userId = userDAO.createUser(newUser);
        if (userId > 0) {
            request.setAttribute("success", "Registration successful! Please log in.");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("/views/register.jsp").forward(request, response);
        }
    }

    /**
     * Handle user logout
     */
    private void handleLogout(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        HttpSession session = request.getSession();
        if (session != null) {
            String username = (String) session.getAttribute("username");
            System.out.println("User logged out: " + username);
            session.invalidate();
        }

        response.sendRedirect(request.getContextPath() + "/views/login.jsp");
    }

    /**
     * Extract action from URL path
     * /auth/login -> login
     */
    private String extractAction(String pathInfo) {
        if (pathInfo == null || pathInfo.length() <= 1) {
            return "";
        }
        return pathInfo.substring(1); // Remove leading slash
    }
}
