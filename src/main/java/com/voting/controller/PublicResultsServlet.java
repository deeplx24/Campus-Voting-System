package com.voting.controller;

import com.voting.dao.CandidateDAO;
import com.voting.dao.ElectionDAO;
import com.voting.model.Candidate;
import com.voting.model.Election;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/api/results")
public class PublicResultsServlet extends HttpServlet {
    private CandidateDAO candidateDAO = new CandidateDAO();
    private ElectionDAO electionDAO = new ElectionDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        List<Election> elections = electionDAO.getAllElections();

        StringBuilder json = new StringBuilder();
        json.append("[");

        for (int i = 0; i < elections.size(); i++) {
            Election e = elections.get(i);
            List<Candidate> candidates = candidateDAO.getCandidatesByElection(e.getId());

            json.append("{");
            json.append("\"id\":").append(e.getId()).append(",");
            json.append("\"title\":\"").append(escape(e.getTitle())).append("\",");
            json.append("\"candidates\":[");

            for (int j = 0; j < candidates.size(); j++) {
                Candidate c = candidates.get(j);
                json.append("{");
                json.append("\"id\":").append(c.getId()).append(",");
                json.append("\"name\":\"").append(escape(c.getName())).append("\",");
                json.append("\"position\":\"").append(escape(c.getPosition())).append("\",");
                json.append("\"voteCount\":").append(c.getVoteCount());
                json.append("}");
                if (j < candidates.size() - 1)
                    json.append(",");
            }
            json.append("]");
            json.append("}");
            if (i < elections.size() - 1)
                json.append(",");
        }
        json.append("]");

        PrintWriter out = response.getWriter();
        out.print(json.toString());
        out.flush();
    }

    // Simple escape for JSON strings
    private String escape(String s) {
        if (s == null)
            return "";
        return s.replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r");
    }
}
