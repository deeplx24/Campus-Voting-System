package com.voting.model;

public class Election {
    private int id;
    private String title;
    private String description;
    private String status;

    private boolean isPublished;
    private java.sql.Timestamp endTime;

    public Election() {
    }

    public Election(int id, String title, String description, String status, boolean isPublished,
            java.sql.Timestamp endTime) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.status = status;
        this.isPublished = isPublished;
        this.endTime = endTime;
    }

    // Kept for backward compatibility
    public Election(int id, String title, String description, String status, boolean isPublished) {
        this(id, title, description, status, isPublished, null);
    }

    // Kept for backward compatibility
    public Election(int id, String title, String description, String status) {
        this(id, title, description, status, false, null);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public boolean isPublished() {
        return isPublished;
    }

    public void setPublished(boolean published) {
        isPublished = published;
    }

    public java.sql.Timestamp getEndTime() {
        return endTime;
    }

    public void setEndTime(java.sql.Timestamp endTime) {
        this.endTime = endTime;
    }
}
