package com.codtech.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.codtech.model.Task;
import com.codtech.util.DBConnection;

public class TaskDAO {

    // Add Task
    public boolean addTask(Task task) {

        String sql = "INSERT INTO tasks (task_name, description, priority, status, due_date, project_id) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, task.getTaskName());
            ps.setString(2, task.getDescription());
            ps.setString(3, task.getPriority());
            ps.setString(4, task.getStatus());
            ps.setDate(5, task.getDueDate());
            ps.setInt(6, task.getProjectId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // View Tasks by Project
    public List<Task> getTasksByProject(int projectId) {

        List<Task> tasks = new ArrayList<>();

        String sql = "SELECT * FROM tasks WHERE project_id = ? ORDER BY task_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, projectId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Task task = new Task();

                    task.setTaskId(rs.getInt("task_id"));
                    task.setTaskName(rs.getString("task_name"));
                    task.setDescription(rs.getString("description"));
                    task.setPriority(rs.getString("priority"));
                    task.setStatus(rs.getString("status"));
                    task.setDueDate(rs.getDate("due_date"));
                    task.setProjectId(rs.getInt("project_id"));

                    tasks.add(task);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return tasks;
    }
    
 // Update Task
    public boolean updateTask(Task task) {

        String sql = "UPDATE tasks SET task_name=?, description=?, priority=?, status=?, due_date=? WHERE task_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, task.getTaskName());
            ps.setString(2, task.getDescription());
            ps.setString(3, task.getPriority());
            ps.setString(4, task.getStatus());
            ps.setDate(5, task.getDueDate());
            ps.setInt(6, task.getTaskId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    } 
    
 // Delete Task
    public boolean deleteTask(int taskId) {

        String sql = "DELETE FROM tasks WHERE task_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, taskId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
 // Get Task By ID
    public Task getTaskById(int taskId) {

        String sql = "SELECT * FROM tasks WHERE task_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, taskId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Task task = new Task();

                    task.setTaskId(rs.getInt("task_id"));
                    task.setTaskName(rs.getString("task_name"));
                    task.setDescription(rs.getString("description"));
                    task.setPriority(rs.getString("priority"));
                    task.setStatus(rs.getString("status"));
                    task.setDueDate(rs.getDate("due_date"));
                    task.setProjectId(rs.getInt("project_id"));

                    return task;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
    
 // Count Pending Tasks
    public int getPendingTasks(int userId) {

        String sql = "SELECT COUNT(*) FROM tasks t JOIN projects p ON t.project_id = p.project_id WHERE p.user_id=? AND t.status='Pending'";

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
    
 // Count In Progress Tasks
    public int getInProgressTasks(int userId) {

        String sql = "SELECT COUNT(*) FROM tasks t JOIN projects p ON t.project_id = p.project_id WHERE p.user_id=? AND t.status='In Progress'";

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
    
 // Count Completed Tasks
    public int getCompletedTasks(int userId) {

        String sql = "SELECT COUNT(*) FROM tasks t JOIN projects p ON t.project_id = p.project_id WHERE p.user_id=? AND t.status='Completed'";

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
    
 // Search Tasks by Name
    public List<Task> searchTasks(int projectId, String search) {

        List<Task> tasks = new ArrayList<>();

        String sql = "SELECT * FROM tasks WHERE project_id=? AND task_name LIKE ? AND (status=? OR ?='') ORDER BY task_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, projectId);
            ps.setString(2, "%" + search + "%");

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Task task = new Task();

                    task.setTaskId(rs.getInt("task_id"));
                    task.setTaskName(rs.getString("task_name"));
                    task.setDescription(rs.getString("description"));
                    task.setPriority(rs.getString("priority"));
                    task.setStatus(rs.getString("status"));
                    task.setDueDate(rs.getDate("due_date"));
                    task.setProjectId(rs.getInt("project_id"));

                    tasks.add(task);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return tasks;
    }
    
 // Filter Tasks by Status and Search
    public List<Task> filterTasks(int projectId, String search, String status) {

        List<Task> tasks = new ArrayList<>();

        String sql = "SELECT * FROM tasks WHERE project_id=? AND task_name LIKE ? AND (?='' OR status=?) ORDER BY task_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, projectId);
            ps.setString(2, "%" + search + "%");
            ps.setString(3, status);
            ps.setString(4, status);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Task task = new Task();

                    task.setTaskId(rs.getInt("task_id"));
                    task.setTaskName(rs.getString("task_name"));
                    task.setDescription(rs.getString("description"));
                    task.setPriority(rs.getString("priority"));
                    task.setStatus(rs.getString("status"));
                    task.setDueDate(rs.getDate("due_date"));
                    task.setProjectId(rs.getInt("project_id"));

                    tasks.add(task);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return tasks;
    }
}