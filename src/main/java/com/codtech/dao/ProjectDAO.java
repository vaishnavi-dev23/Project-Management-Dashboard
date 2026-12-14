package com.codtech.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.codtech.model.Project;
import com.codtech.util.DBConnection;

public class ProjectDAO {

    // Add Project
    public boolean addProject(Project project) {

        String sql = "INSERT INTO projects "
                + "(project_name, description, start_date, end_date, status, user_id) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, project.getProjectName());
            ps.setString(2, project.getDescription());
            ps.setDate(3, project.getStartDate());
            ps.setDate(4, project.getEndDate());
            ps.setString(5, project.getStatus());
            ps.setInt(6, project.getUserId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // View All Projects of Logged-in User
    public List<Project> getProjectsByUser(int userId) {

        List<Project> projects = new ArrayList<>();

        String sql = "SELECT * FROM projects WHERE user_id = ? ORDER BY project_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Project project = new Project();

                    project.setProjectId(rs.getInt("project_id"));
                    project.setProjectName(rs.getString("project_name"));
                    project.setDescription(rs.getString("description"));
                    project.setStartDate(rs.getDate("start_date"));
                    project.setEndDate(rs.getDate("end_date"));
                    project.setStatus(rs.getString("status"));
                    project.setUserId(rs.getInt("user_id"));

                    projects.add(project);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return projects;
    }
    
 // Update Project
    public boolean updateProject(Project project) {

        String sql = "UPDATE projects SET project_name=?, description=?, "
                + "start_date=?, end_date=?, status=? "
                + "WHERE project_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, project.getProjectName());
            ps.setString(2, project.getDescription());
            ps.setDate(3, project.getStartDate());
            ps.setDate(4, project.getEndDate());
            ps.setString(5, project.getStatus());
            ps.setInt(6, project.getProjectId());
            ps.setInt(7, project.getUserId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
 // Delete Project
    public boolean deleteProject(int projectId, int userId) {

        String sql = "DELETE FROM projects WHERE project_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, projectId);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
 // Get Project By ID
    public Project getProjectById(int projectId, int userId) {

        String sql = "SELECT * FROM projects WHERE project_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, projectId);
            ps.setInt(2, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    Project project = new Project();

                    project.setProjectId(rs.getInt("project_id"));
                    project.setProjectName(rs.getString("project_name"));
                    project.setDescription(rs.getString("description"));
                    project.setStartDate(rs.getDate("start_date"));
                    project.setEndDate(rs.getDate("end_date"));
                    project.setStatus(rs.getString("status"));
                    project.setUserId(rs.getInt("user_id"));

                    return project;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    } 
    
 // Count Total Projects
    public int getTotalProjects(int userId) {

        String sql = "SELECT COUNT(*) FROM projects WHERE user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }  
    
 // Search Projects by Name
    public List<Project> searchProjects(int userId, String search) {

        List<Project> projects = new ArrayList<>();

        String sql = "SELECT * FROM projects WHERE user_id=? AND project_name LIKE ? ORDER BY project_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, "%" + search + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Project project = new Project();

                    project.setProjectId(rs.getInt("project_id"));
                    project.setProjectName(rs.getString("project_name"));
                    project.setDescription(rs.getString("description"));
                    project.setStartDate(rs.getDate("start_date"));
                    project.setEndDate(rs.getDate("end_date"));
                    project.setStatus(rs.getString("status"));
                    project.setUserId(rs.getInt("user_id"));

                    projects.add(project);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return projects;
    }  
}