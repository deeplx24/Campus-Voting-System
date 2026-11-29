package com.voting.controller;

import com.voting.dao.AuditLogDAO;
import com.voting.dao.CandidateDAO;
import com.voting.dao.ElectionDAO;
import com.voting.model.AuditLog;
import com.voting.model.Candidate;
import com.voting.model.Election;
import com.voting.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private CandidateDAO candidateDAO = new CandidateDAO();
    private ElectionDAO electionDAO = new ElectionDAO();
    private AuditLogDAO auditLogDAO = new AuditLogDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("index.jsp");
            return;
        }

        User admin = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        if ("addCandidate".equals(action)) {
            String name = request.getParameter("name");
            String position = request.getParameter("position");
            int electionId = Integer.parseInt(request.getParameter("electionId"));

            Candidate candidate = new Candidate(0, name, position, 0, electionId);
            candidateDAO.addCandidate(candidate);

            auditLogDAO.logAction(admin.getId(), "Added Candidate: " + name + " to Election ID: " + electionId);
            response.sendRedirect("admin_dashboard.jsp?success=Candidate added successfully!");

        } else if ("deleteCandidate".equals(action)) {
            int candidateId = Integer.parseInt(request.getParameter("candidateId"));
            candidateDAO.deleteCandidate(candidateId);

            auditLogDAO.logAction(admin.getId(), "Deleted Candidate ID: " + candidateId);
            response.sendRedirect("admin_dashboard.jsp?success=Candidate deleted successfully!");

        } else if ("updateCandidate".equals(action)) {
            int candidateId = Integer.parseInt(request.getParameter("candidateId"));
            String name = request.getParameter("name");
            String position = request.getParameter("position");

            Candidate c = candidateDAO.getCandidateById(candidateId);
            if (c != null) {
                c.setName(name);
                c.setPosition(position);
                candidateDAO.updateCandidate(c);
                auditLogDAO.logAction(admin.getId(), "Updated Candidate ID: " + candidateId);
            }
            response.sendRedirect("admin_dashboard.jsp?success=Candidate updated successfully!");

        } else if ("addElection".equals(action)) {
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String endTimeStr = request.getParameter("endTime");

            java.sql.Timestamp endTime = null;
            if (endTimeStr != null && !endTimeStr.trim().isEmpty()) {
                try {
                    if (endTimeStr.length() == 16) {
                        endTimeStr += ":00";
                    }
                    endTime = java.sql.Timestamp.valueOf(endTimeStr.replace("T", " "));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            Election election = new Election(0, title, description, "OPEN", false, endTime);
            electionDAO.addElection(election);

            auditLogDAO.logAction(admin.getId(), "Created Election: " + title);
            response.sendRedirect("admin_dashboard.jsp?success=Election created successfully!");

        } else if ("deleteElection".equals(action)) {
            int electionId = Integer.parseInt(request.getParameter("electionId"));
            electionDAO.deleteElection(electionId);

            auditLogDAO.logAction(admin.getId(), "Deleted Election ID: " + electionId);
            response.sendRedirect("admin_dashboard.jsp?success=Election deleted successfully!");

        } else if ("closeElection".equals(action)) {
            int electionId = Integer.parseInt(request.getParameter("electionId"));
            String status = request.getParameter("status");

            if ("ENDED".equals(status) || "ABORTED".equals(status)) {
                electionDAO.updateStatus(electionId, status);
                auditLogDAO.logAction(admin.getId(), "Closed Election ID: " + electionId + " with status: " + status);
            }
            response.sendRedirect("admin_dashboard.jsp?success=Election status updated!");

        } else if ("publishResults".equals(action)) {
            int electionId = Integer.parseInt(request.getParameter("electionId"));
            electionDAO.publishResults(electionId);

            auditLogDAO.logAction(admin.getId(), "Published Results for Election ID: " + electionId);
            response.sendRedirect("admin_dashboard.jsp?success=Results published and election ended!");

        } else if ("updateElectionTime".equals(action)) {
            int electionId = Integer.parseInt(request.getParameter("electionId"));
            String endTimeStr = request.getParameter("endTime");

            java.sql.Timestamp endTime = null;
            if (endTimeStr != null && !endTimeStr.trim().isEmpty()) {
                try {
                    if (endTimeStr.length() == 16) {
                        endTimeStr += ":00";
                    }
                    endTime = java.sql.Timestamp.valueOf(endTimeStr.replace("T", " "));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            electionDAO.updateEndTime(electionId, endTime);
            auditLogDAO.logAction(admin.getId(), "Updated Time for Election ID: " + electionId);
            response.sendRedirect("admin_dashboard.jsp?success=Election time updated!");
        }
    }
}
