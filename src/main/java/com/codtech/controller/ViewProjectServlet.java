package com.codtech.controller;

import java.io.IOException;
import java.util.List;

import com.codtech.model.Project;
import com.codtech.model.User;
import com.codtech.service.ProjectService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/viewProjects")
public class ViewProjectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProjectService projectService = new ProjectService();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        String search = request.getParameter("search");

        List<Project> projects;

        if (search != null && !search.trim().isEmpty()) {
            projects = projectService.searchProjects(
                    user.getUserId(), search.trim());
        } else {
            projects = projectService.getProjectsByUser(user.getUserId());
        }

        request.setAttribute("projects", projects);

        request.getRequestDispatcher("/project.jsp")
                .forward(request, response);
    }
}