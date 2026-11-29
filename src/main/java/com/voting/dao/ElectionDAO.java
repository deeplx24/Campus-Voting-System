package com.voting.dao;

import com.voting.model.Election;
import com.voting.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ElectionDAO {
    public List<Election> getAllElections() {
        checkScheduledExpirations(); // Auto-expire before fetching

        List<Election> elections = new ArrayList<>();
        String sql = "SELECT * FROM elections ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                elections.add(new Election(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("status"),
                        rs.getBoolean("is_published"),
                        rs.getTimestamp("end_time")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return elections;
    }

    public Election getElectionById(int id) {
        String sql = "SELECT * FROM elections WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new Election(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("status"),
                        rs.getBoolean("is_published"),
                        rs.getTimestamp("end_time"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null; // Handle null in service
    }

    public void addElection(Election election) {
        String sql = "INSERT INTO elections (title, description, status, is_published, end_time) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, election.getTitle());
            stmt.setString(2, election.getDescription());
            stmt.setString(3, election.getStatus());
            stmt.setBoolean(4, election.isPublished());
            stmt.setTimestamp(5, election.getEndTime());
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateEndTime(int id, java.sql.Timestamp endTime) {
        String sql = "UPDATE elections SET end_time = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setTimestamp(1, endTime);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void checkScheduledExpirations() {
        // Find OPEN elections where end_time has passed
        String selectSql = "SELECT id FROM elections WHERE status = 'OPEN' AND end_time IS NOT NULL AND end_time <= NOW()";
        String updateSql = "UPDATE elections SET status = 'ENDED', is_published = TRUE WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement selectStmt = conn.prepareStatement(selectSql);
                PreparedStatement updateStmt = conn.prepareStatement(updateSql)) {

            ResultSet rs = selectStmt.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                updateStmt.setInt(1, id);
                updateStmt.executeUpdate();
                System.out.println("Auto-expired election ID: " + id);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteElection(int id) {
        String sql = "DELETE FROM elections WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateStatus(int id, String status) {
        String sql = "UPDATE elections SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void publishResults(int id) {
        // Publish sets is_published = TRUE and status = 'ENDED'
        String sql = "UPDATE elections SET is_published = TRUE, status = 'ENDED' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
