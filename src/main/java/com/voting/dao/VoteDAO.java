package com.voting.dao;

import com.voting.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class VoteDAO {

    public boolean hasVotedForPosition(int userId, int electionId, String position) {
        String sql = "SELECT v.id FROM votes v " +
                "JOIN candidates c ON v.candidate_id = c.id " +
                "WHERE v.user_id = ? AND v.election_id = ? AND c.position = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, electionId);
            stmt.setString(3, position);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Kept for backward compatibility if needed, but strictly we should use the
    // above.
    public boolean hasVoted(int userId, int electionId) {
        // This checks if they voted at all in the election. Useful for some UI logic.
        String sql = "SELECT id FROM votes WHERE user_id = ? AND election_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            stmt.setInt(2, electionId);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public void castVote(int userId, int electionId, int candidateId) {
        String sql = "INSERT INTO votes (user_id, election_id, candidate_id) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, electionId);
            stmt.setInt(3, candidateId);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
