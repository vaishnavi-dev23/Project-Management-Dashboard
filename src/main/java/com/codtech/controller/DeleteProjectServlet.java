package com.codtech.controller;

import java.io.IOException;

import com.codtech.model.User;
import com.codtech.service.ProjectService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/deleteProject")
public class DeleteProjectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProjectService projectService = new ProjectService();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        User user = (session == null) ? null
                : (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {

            int projectId = Integer.parseInt(request.getParameter("id"));

            if (projectService.deleteProject(projectId, user.getUserId())) {
                response.sendRedirect("viewProjects");
            } else {
                response.sendRedirect("viewProjects?error=delete");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects?error=invalid");
        }
    }
}