
	package com.codtech.model;

	import java.sql.Date;

	public class Project {

	    private int projectId;
	    private String projectName;
	    private String description;
	    private Date startDate;
	    private Date endDate;
	    private String status;
	    private int userId;

	    public Project() {
	    }

	    public Project(String projectName, String description,
	                   Date startDate, Date endDate,
	                   String status, int userId) {
	        this.projectName = projectName;
	        this.description = description;
	        this.startDate = startDate;
	        this.endDate = endDate;
	        this.status = status;
	        this.userId = userId;
	    }

	    public int getProjectId() {
	        return projectId;
	    }

	    public void setProjectId(int projectId) {
	        this.projectId = projectId;
	    }

	    public String getProjectName() {
	        return projectName;
	    }

	    public void setProjectName(String projectName) {
	        this.projectName = projectName;
	    }

	    public String getDescription() {
	        return description;
	    }

	    public void setDescription(String description) {
	        this.description = description;
	    }

	    public Date getStartDate() {
	        return startDate;
	    }

	    public void setStartDate(Date startDate) {
	        this.startDate = startDate;
	    }

	    public Date getEndDate() {
	        return endDate;
	    }

	    public void setEndDate(Date endDate) {
	        this.endDate = endDate;
	    }

	    public String getStatus() {
	        return status;
	    }

	    public void setStatus(String status) {
	        this.status = status;
	    }

	    public int getUserId() {
	        return userId;
	    }

	    public void setUserId(int userId) {
	        this.userId = userId;
	    }
	}

