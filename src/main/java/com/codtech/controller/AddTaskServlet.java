package com.codtech.controller;

import java.io.IOException;
import java.sql.Date;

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

@WebServlet("/addTask")
public class AddTaskServlet extends HttpServlet {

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

            request.setAttribute("project", project);

            request.getRequestDispatcher("/add-task.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects");
        }
    }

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

            String taskName = request.getParameter("taskName");
            String description = request.getParameter("description");
            String priority = request.getParameter("priority");
            String status = request.getParameter("status");
            String dueDate = request.getParameter("dueDate");

            int projectId = Integer.parseInt(
                    request.getParameter("projectId"));

            if (taskName == null || taskName.trim().isEmpty()
                    || dueDate == null || dueDate.isEmpty()) {

                request.setAttribute("error",
                        "Task name and due date are required.");

                request.getRequestDispatcher("/add-task.jsp")
                        .forward(request, response);
                return;
            }

            Project project = projectService.getProjectById(
                    projectId, user.getUserId());

            if (project == null) {
                response.sendRedirect("viewProjects");
                return;
            }

            Task task = new Task(
                    taskName.trim(),
                    description,
                    priority,
                    status,
                    Date.valueOf(dueDate),
                    projectId
            );

            if (taskService.addTask(task)) {
                response.sendRedirect(
                        "viewTasks?projectId=" + projectId);
            } else {
                request.setAttribute("error",
                        "Unable to add task. Please try again.");

                request.setAttribute("project", project);

                request.getRequestDispatcher("/add-task.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects");
        }
    }
}