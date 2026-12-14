package com.codtech.service;

import java.util.List;

import com.codtech.dao.TaskDAO;
import com.codtech.model.Task;

public class TaskService {

    private TaskDAO taskDAO = new TaskDAO();

    public boolean addTask(Task task) {
        return taskDAO.addTask(task);
    }

    public List<Task> getTasksByProject(int projectId) {
        return taskDAO.getTasksByProject(projectId);
    }

    public Task getTaskById(int taskId) {
        return taskDAO.getTaskById(taskId);
    }

    public boolean updateTask(Task task) {
        return taskDAO.updateTask(task);
    }

    public boolean deleteTask(int taskId) {
        return taskDAO.deleteTask(taskId);
    }

    public List<Task> searchTasks(int projectId, String search) {
        return taskDAO.searchTasks(projectId, search);
    }

    public List<Task> filterTasks(int projectId, String search, String status) {
        return taskDAO.filterTasks(projectId, search, status);
    }

    public int getPendingTasks(int userId) {
        return taskDAO.getPendingTasks(userId);
    }

    public int getInProgressTasks(int userId) {
        return taskDAO.getInProgressTasks(userId);
    }

    public int getCompletedTasks(int userId) {
        return taskDAO.getCompletedTasks(userId);
    }
}