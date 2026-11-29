package com.voting.controller;

import com.voting.dao.CandidateDAO;
import com.voting.dao.VoteDAO;
import com.voting.dao.AuditLogDAO;
import com.voting.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/vote")
public class VoteServlet extends HttpServlet {
    private CandidateDAO candidateDAO = new CandidateDAO();
    private VoteDAO voteDAO = new VoteDAO();
    private AuditLogDAO auditLogDAO = new AuditLogDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        int userId = user.getId();
        int candidateId = Integer.parseInt(request.getParameter("candidateId"));
        int electionId = Integer.parseInt(request.getParameter("electionId")); // New parameter

        // Fetch candidate to get position
        com.voting.model.Candidate candidate = candidateDAO.getCandidateById(candidateId);
        if (candidate == null) {
            response.sendRedirect("election_login.jsp?electionId=" + electionId + "&error=Invalid Candidate");
            return;
        }

        // Check if user has already voted for THIS position in THIS election
        if (voteDAO.hasVotedForPosition(userId, electionId, candidate.getPosition())) {
            response.sendRedirect(
                    "election_login.jsp?electionId=" + electionId + "&error=You have already voted for the position: "
                            + candidate.getPosition());
            return;
        }

        // Record vote
        candidateDAO.incrementVote(candidateId);
        voteDAO.castVote(userId, electionId, candidateId);

        // Log action
        auditLogDAO.logAction(userId, "Voted for Candidate ID: " + candidateId + " in Election ID: " + electionId);

        response.sendRedirect("election_login.jsp?electionId=" + electionId + "&success=Vote cast successfully!");
    }
}
