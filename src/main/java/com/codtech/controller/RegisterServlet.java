package com.codtech.controller;

import java.io.IOException;

import com.codtech.dao.UserDAO;
import com.codtech.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
    	
    	System.out.println("REGISTER SERVLET CALLED!");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        System.out.println("Full Name: " + fullName);
        System.out.println("Email: " + email);
        System.out.println("Password Length: " + (password == null ? "null" : password.length()));

        if (fullName == null || email == null || password == null
                || fullName.trim().isEmpty()
                || email.trim().isEmpty()
                || password.length() < 8) {

            request.setAttribute("error", "Please enter valid details. Password must be at least 8 characters.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User(fullName.trim(), email.trim(), password);
        System.out.println("ABOUT TO CALL USERDAO");
        boolean status = userDAO.registerUser(user);

        if (status) {

            response.sendRedirect("login.jsp?success=registered");

        } else {

            request.setAttribute("error", "Registration failed. Email may already exist.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
        }
    }
}