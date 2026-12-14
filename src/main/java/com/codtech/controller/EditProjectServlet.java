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

@WebServlet("/editProject")
public class EditProjectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProjectService projectService = new ProjectService();

    @Override
    protected void doPost(HttpServletRequest request,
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

            int projectId = Integer.parseInt(
                    request.getParameter("projectId"));

            Project project = new Project();

            project.setProjectId(projectId);
            project.setProjectName(request.getParameter("projectName"));
            project.setDescription(request.getParameter("description"));
            project.setStartDate(Date.valueOf(request.getParameter("startDate")));
            project.setEndDate(Date.valueOf(request.getParameter("endDate")));
            project.setStatus(request.getParameter("status"));
            project.setUserId(user.getUserId());

            if (projectService.updateProject(project)) {
                response.sendRedirect("viewProjects");
            } else {
                response.sendRedirect("viewProjects?error=update");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects?error=invalid");
        }
    }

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

            Project project = projectService.getProjectById(
                    projectId, user.getUserId());

            if (project != null) {
                request.setAttribute("project", project);

                request.getRequestDispatcher("/edit-project.jsp")
                        .forward(request, response);

            } else {
                response.sendRedirect("viewProjects");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects");
        }
    }
}