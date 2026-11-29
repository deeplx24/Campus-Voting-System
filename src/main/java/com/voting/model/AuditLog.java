package com.voting.model;

import java.sql.Timestamp;

public class AuditLog {
    private int id;
    private int userId;
    private String action;
    private Timestamp timestamp;
    private String username; // For display purposes

    public AuditLog(int id, int userId, String action, Timestamp timestamp, String username) {
        this.id = id;
        this.userId = userId;
        this.action = action;
        this.timestamp = timestamp;
        this.username = username;
    }

    public int getId() { return id; }
    public int getUserId() { return userId; }
    public String getAction() { return action; }
    public Timestamp getTimestamp() { return timestamp; }
    public String getUsername() { return username; }
}
