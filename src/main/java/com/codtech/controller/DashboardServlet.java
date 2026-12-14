package com.codtech.controller;

import java.io.IOException;

import com.codtech.model.User;
import com.codtech.service.ProjectService;
import com.codtech.service.TaskService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProjectService projectService = new ProjectService();
    private TaskService taskService = new TaskService();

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

        int userId = user.getUserId();

        request.setAttribute("totalProjects",
                projectService.getTotalProjects(userId));

        request.setAttribute("pendingTasks",
                taskService.getPendingTasks(userId));

        request.setAttribute("inProgressTasks",
                taskService.getInProgressTasks(userId));

        request.setAttribute("completedTasks",
                taskService.getCompletedTasks(userId));

        request.getRequestDispatcher("/dashboard.jsp")
                .forward(request, response);
    }
}