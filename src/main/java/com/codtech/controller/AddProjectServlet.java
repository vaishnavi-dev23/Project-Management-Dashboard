package com.codtech.controller;

import java.io.IOException;
import java.sql.Date;

import com.codtech.model.Project;
import com.codtech.model.User;
import com.codtech.service.ProjectService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addProject")
public class AddProjectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProjectService projectService = new ProjectService();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        String projectName = request.getParameter("projectName");
        String description = request.getParameter("description");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        String status = request.getParameter("status");

        if (projectName == null || projectName.trim().isEmpty()
                || startDate == null || startDate.isEmpty()
                || endDate == null || endDate.isEmpty()) {

            response.sendRedirect("add-project.jsp?error=invalid");
            return;
        }

        try {

            Project project = new Project(
                    projectName.trim(),
                    description,
                    Date.valueOf(startDate),
                    Date.valueOf(endDate),
                    status,
                    user.getUserId()
            );

            boolean result = projectService.addProject(project);

            if (result) {
                response.sendRedirect("viewProjects");
            } else {
                response.sendRedirect("add-project.jsp?error=failed");
            }

        } catch (IllegalArgumentException e) {
            response.sendRedirect("add-project.jsp?error=invalid");
        }
    }
}