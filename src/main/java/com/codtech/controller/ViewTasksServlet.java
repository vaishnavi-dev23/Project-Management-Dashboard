package com.codtech.controller;

import java.io.IOException;
import java.util.List;

import com.codtech.model.Project;
import com.codtech.model.Task;
import com.codtech.model.User;
import com.codtech.service.ProjectService;
import com.codtech.service.TaskService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/viewTasks")
public class ViewTasksServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private TaskService taskService = new TaskService();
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

            int projectId = Integer.parseInt(
                    request.getParameter("projectId"));

            Project project = projectService.getProjectById(
                    projectId, user.getUserId());

            if (project == null) {
                response.sendRedirect("viewProjects");
                return;
            }

            String search = request.getParameter("search");
            String status = request.getParameter("status");

            if (search == null) {
                search = "";
            }

            if (status == null) {
                status = "";
            }

            List<Task> tasks = taskService.filterTasks(
                    projectId, search.trim(), status);

            request.setAttribute("tasks", tasks);
            request.setAttribute("projectId", projectId);

            request.getRequestDispatcher("/tasks.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects");
        }
    }
}