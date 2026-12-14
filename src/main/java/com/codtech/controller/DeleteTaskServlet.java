package com.codtech.controller;

import java.io.IOException;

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

@WebServlet("/deleteTask")
public class DeleteTaskServlet extends HttpServlet {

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

            int taskId = Integer.parseInt(
                    request.getParameter("id"));

            Task task = taskService.getTaskById(taskId);

            if (task == null) {
                response.sendRedirect("viewProjects");
                return;
            }

            Project project = projectService.getProjectById(
                    task.getProjectId(), user.getUserId());

            if (project == null) {
                response.sendRedirect("viewProjects");
                return;
            }

            int projectId = task.getProjectId();

            taskService.deleteTask(taskId);

            response.sendRedirect(
                    "viewTasks?projectId=" + projectId);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewProjects");
        }
    }
}