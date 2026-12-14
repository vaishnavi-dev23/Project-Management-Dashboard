package com.codtech.service;

import java.util.List;

import com.codtech.dao.ProjectDAO;
import com.codtech.model.Project;

public class ProjectService {

    private ProjectDAO projectDAO = new ProjectDAO();

    public boolean addProject(Project project) {
        return projectDAO.addProject(project);
    }

    public List<Project> getProjectsByUser(int userId) {
        return projectDAO.getProjectsByUser(userId);
    }

    public Project getProjectById(int projectId, int userId) {
        return projectDAO.getProjectById(projectId, userId);
    }

    public boolean updateProject(Project project) {
        return projectDAO.updateProject(project);
    }

    public boolean deleteProject(int projectId, int userId) {
        return projectDAO.deleteProject(projectId, userId);
    }

    public int getTotalProjects(int userId) {
        return projectDAO.getTotalProjects(userId);
    }

    public List<Project> searchProjects(int userId, String search) {
        return projectDAO.searchProjects(userId, search);
    }
}