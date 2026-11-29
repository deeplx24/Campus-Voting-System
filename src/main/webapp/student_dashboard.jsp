<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.voting.model.User" %>
        <%@ page import="com.voting.model.Candidate" %>
            <%@ page import="com.voting.dao.CandidateDAO" %>
                <%@ page import="java.util.List" %>
                    <% User user=(User) session.getAttribute("user"); if (user==null ||
                        !"STUDENT".equals(user.getRole())) { response.sendRedirect("index.jsp"); return; } CandidateDAO
                        candidateDAO=new CandidateDAO(); List<Candidate> candidates = candidateDAO.getAllCandidates();
                        %>
                        <!DOCTYPE html>
                        <html>

                        <head>
                            <title>Student Dashboard</title>
                            <link rel="stylesheet" type="text/css" href="css/style.css">
                        </head>

                        <body>
                            <div class="dashboard-container">
                                <h1>Welcome, <%= user.getUsername() %>
                                </h1>

                                <% if (request.getParameter("success") !=null) { %>
                                    <p class="success">
                                        <%= request.getParameter("success") %>
                                    </p>
                                    <% } %>
                                        <% if (request.getParameter("error") !=null) { %>
                                            <p class="error">
                                                <%= request.getParameter("error") %>
                                            </p>
                                            <% } %>

                                                <% if (user.isHasVoted()) { %>
                                                    <div class="results-section">
                                                        <h2>Live Results</h2>
                                                        <p class="success">You have successfully cast your vote!</p>
                                                        <table>
                                                            <thead>
                                                                <tr>
                                                                    <th>Candidate</th>
                                                                    <th>Position</th>
                                                                    <th>Votes</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <% for (Candidate c : candidates) { %>
                                                                    <tr>
                                                                        <td>
                                                                            <%= c.getName() %>
                                                                        </td>
                                                                        <td>
                                                                            <%= c.getPosition() %>
                                                                        </td>
                                                                        <td>
                                                                            <%= c.getVoteCount() %>
                                                                        </td>
                                                                    </tr>
                                                                    <% } %>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                    <% } else { %>
                                                        <div class="voting-section">
                                                            <h2>Cast Your Vote</h2>
                                                            <table>
                                                                <thead>
                                                                    <tr>
                                                                        <th>Candidate</th>
                                                                        <th>Position</th>
                                                                        <th>Action</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% for (Candidate c : candidates) { %>
                                                                        <tr>
                                                                            <td>
                                                                                <%= c.getName() %>
                                                                            </td>
                                                                            <td>
                                                                                <%= c.getPosition() %>
                                                                            </td>
                                                                            <td>
                                                                                <form action="vote" method="post"
                                                                                    style="margin:0;">
                                                                                    <input type="hidden"
                                                                                        name="candidateId"
                                                                                        value="<%= c.getId() %>">
                                                                                    <button type="submit">Vote</button>
                                                                                </form>
                                                                            </td>
                                                                        </tr>
                                                                        <% } %>
                                                                </tbody>
                                                            </table>
                                                        </div>
                                                        <% } %>

                                                            <a href="logout" class="logout-btn">Logout</a>
                            </div>
                        </body>

                        </html>