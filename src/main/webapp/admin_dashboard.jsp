<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.voting.model.User" %>
        <%@ page import="com.voting.model.Candidate" %>
            <%@ page import="com.voting.model.Election" %>
                <%@ page import="com.voting.model.AuditLog" %>
                    <%@ page import="com.voting.dao.CandidateDAO" %>
                        <%@ page import="com.voting.dao.ElectionDAO" %>
                            <%@ page import="com.voting.dao.AuditLogDAO" %>
                                <%@ page import="java.util.List" %>
                                    <% User user=(User) session.getAttribute("user"); if (user==null ||
                                        !"ADMIN".equals(user.getRole())) { response.sendRedirect("index.jsp"); return; }
                                        CandidateDAO candidateDAO=new CandidateDAO(); ElectionDAO electionDAO=new
                                        ElectionDAO(); AuditLogDAO auditLogDAO=new AuditLogDAO(); List<Election>
                                        elections = electionDAO.getAllElections();
                                        List<Candidate> allCandidates = candidateDAO.getAllCandidates();
                                            List<AuditLog> logs = auditLogDAO.getAllLogs();
                                                %>
                                                <!DOCTYPE html>
                                                <html>

                                                <head>
                                                    <title>Admin Dashboard</title>
                                                    <link rel="stylesheet" type="text/css" href="css/style.css">
                                                    <link
                                                        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
                                                        rel="stylesheet">
                                                    <style>
                                                        /* Admin Specific Overrides */
                                                        body {
                                                            background-color: #f1f5f9;
                                                        }

                                                        .main-container {
                                                            max-width: 1400px;
                                                            padding: 2rem;
                                                        }

                                                        /* Grid Layout */
                                                        .dashboard-grid {
                                                            display: grid;
                                                            grid-template-columns: 1fr;
                                                            gap: 2rem;
                                                        }

                                                        @media (min-width: 1024px) {
                                                            .dashboard-grid {
                                                                grid-template-columns: 3fr 1fr;
                                                            }
                                                        }

                                                        /* Section Cards */
                                                        .section-card {
                                                            background: white;
                                                            border-radius: 12px;
                                                            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
                                                            padding: 1.5rem;
                                                            margin-bottom: 2rem;
                                                            border: 1px solid #e2e8f0;
                                                        }

                                                        .section-header {
                                                            display: flex;
                                                            justify-content: space-between;
                                                            align-items: center;
                                                            margin-bottom: 1.5rem;
                                                            border-bottom: 2px solid #fdb913;
                                                            padding-bottom: 0.5rem;
                                                        }

                                                        .section-header h2 {
                                                            margin: 0;
                                                            border: none;
                                                            padding: 0;
                                                        }

                                                        /* Tables */
                                                        .admin-table {
                                                            width: 100%;
                                                            border-collapse: separate;
                                                            border-spacing: 0;
                                                            margin-top: 1rem;
                                                        }

                                                        .admin-table th {
                                                            background-color: #f8fafc;
                                                            color: #475569;
                                                            font-weight: 600;
                                                            text-align: left;
                                                            padding: 1rem;
                                                            border-bottom: 2px solid #e2e8f0;
                                                        }

                                                        .admin-table td {
                                                            padding: 1rem;
                                                            border-bottom: 1px solid #e2e8f0;
                                                            background: white;
                                                            vertical-align: middle;
                                                        }

                                                        .admin-table tr:hover td {
                                                            background-color: #f8fafc;
                                                        }

                                                        /* Action Buttons */
                                                        .action-group {
                                                            display: flex;
                                                            gap: 0.5rem;
                                                            align-items: center;
                                                        }

                                                        .action-btn {
                                                            padding: 0.5rem 1rem;
                                                            border-radius: 6px;
                                                            font-size: 0.875rem;
                                                            font-weight: 500;
                                                            cursor: pointer;
                                                            border: 1px solid transparent;
                                                            transition: all 0.2s;
                                                            min-width: 80px;
                                                            /* Fixed minimum width for uniformity */
                                                            text-align: center;
                                                            display: inline-flex;
                                                            justify-content: center;
                                                            align-items: center;
                                                        }

                                                        .btn-sm {
                                                            padding: 0.25rem 0.75rem;
                                                            font-size: 0.75rem;
                                                            min-width: 30px;
                                                        }

                                                        /* For compact usage */

                                                        .btn-primary {
                                                            background-color: #eff6ff;
                                                            color: #1d4ed8;
                                                            border-color: #dbeafe;
                                                        }

                                                        .btn-primary:hover {
                                                            background-color: #dbeafe;
                                                        }

                                                        .btn-success {
                                                            background-color: #f0fdf4;
                                                            color: #15803d;
                                                            border-color: #dcfce7;
                                                        }

                                                        .btn-success:hover {
                                                            background-color: #dcfce7;
                                                        }

                                                        .btn-warning {
                                                            background-color: #fefce8;
                                                            color: #a16207;
                                                            border-color: #fef08a;
                                                        }

                                                        .btn-warning:hover {
                                                            background-color: #fef08a;
                                                        }

                                                        .btn-danger {
                                                            background-color: #fef2f2;
                                                            color: #b91c1c;
                                                            border-color: #fee2e2;
                                                        }

                                                        .btn-danger:hover {
                                                            background-color: #fee2e2;
                                                        }

                                                        /* Forms */
                                                        .inline-form {
                                                            display: flex;
                                                            gap: 1rem;
                                                            align-items: flex-end;
                                                            background: #f8fafc;
                                                            padding: 1.25rem;
                                                            border-radius: 8px;
                                                            margin-bottom: 1.5rem;
                                                            border: 1px solid #e2e8f0;
                                                            flex-wrap: wrap;
                                                        }

                                                        .form-group {
                                                            flex: 1;
                                                            min-width: 200px;
                                                        }

                                                        .form-group label {
                                                            display: block;
                                                            margin-bottom: 0.5rem;
                                                            font-size: 0.875rem;
                                                            color: #64748b;
                                                            font-weight: 500;
                                                        }

                                                        .form-input {
                                                            width: 100%;
                                                            padding: 0.625rem;
                                                            border: 1px solid #cbd5e1;
                                                            border-radius: 6px;
                                                            font-size: 0.875rem;
                                                        }

                                                        .form-input:focus {
                                                            outline: none;
                                                            border-color: #002147;
                                                            box-shadow: 0 0 0 3px rgba(0, 33, 71, 0.1);
                                                        }

                                                        .status-badge {
                                                            display: inline-block;
                                                            padding: 0.25rem 0.75rem;
                                                            border-radius: 9999px;
                                                            font-size: 0.75rem;
                                                            font-weight: 600;
                                                            text-transform: uppercase;
                                                        }

                                                        .status-OPEN {
                                                            background: #dcfce7;
                                                            color: #166534;
                                                        }

                                                        .status-CLOSED {
                                                            background: #f1f5f9;
                                                            color: #475569;
                                                        }

                                                        .status-ENDED {
                                                            background: #e0e7ff;
                                                            color: #3730a3;
                                                        }

                                                        .status-ABORTED {
                                                            background: #fee2e2;
                                                            color: #991b1b;
                                                        }

                                                        /* Log Table compact */
                                                        .log-table td {
                                                            padding: 0.5rem;
                                                            font-size: 0.8rem;
                                                        }

                                                        /* Edit fields in table */
                                                        .edit-input {
                                                            width: 100%;
                                                            padding: 0.5rem;
                                                            border: 1px solid #e2e8f0;
                                                            border-radius: 4px;
                                                        }
                                                    </style>
                                                </head>

                                                <body>
                                                    <div class="main-container">
                                                        <!-- Header -->
                                                        <header>
                                                            <div
                                                                style="display: flex; justify-content: space-between; align-items: center;">
                                                                <div style="text-align: left;">
                                                                    <h1 style="margin:0; font-size: 1.75rem;">Admin
                                                                        Dashboard</h1>
                                                                    <p style="margin:0; color: #64748b;">Manage
                                                                        elections, candidates, and view logs.</p>
                                                                </div>
                                                                <div
                                                                    style="display: flex; gap: 1rem; align-items: center;">
                                                                    <span style="font-weight: 600; color: #002147;">
                                                                        <%= user.getUsername() %>
                                                                    </span>
                                                                    <a href="logout" class="action-btn btn-danger"
                                                                        style="text-decoration: none;">Logout</a>
                                                                </div>
                                                            </div>
                                                            <% String success=request.getParameter("success"); if
                                                                (success !=null) { %>
                                                                <div
                                                                    style="background: #dcfce7; color: #166534; padding: 1rem; margin-top: 1rem; border-radius: 6px; text-align: center; border: 1px solid #bbf7d0;">
                                                                    <%= success %>
                                                                </div>
                                                                <% } %>
                                                        </header>

                                                        <div class="dashboard-grid">

                                                            <!-- Left Column: Main Management -->
                                                            <div class="main-content">

                                                                <!-- 1. Elections Management -->
                                                                <div class="section-card">
                                                                    <div class="section-header">
                                                                        <h2>Elections</h2>
                                                                    </div>

                                                                    <!-- Create Election Form -->
                                                                    <form action="admin" method="post"
                                                                        class="inline-form">
                                                                        <input type="hidden" name="action"
                                                                            value="addElection">
                                                                        <div class="form-group" style="flex: 2;">
                                                                            <label>Election Title</label>
                                                                            <input type="text" name="title"
                                                                                class="form-input"
                                                                                placeholder="e.g., IEEE Annual Election"
                                                                                required>
                                                                        </div>
                                                                        <div class="form-group" style="flex: 3;">
                                                                            <label>Description</label>
                                                                            <input type="text" name="description"
                                                                                class="form-input"
                                                                                placeholder="Brief description..."
                                                                                required>
                                                                        </div>
                                                                        <button type="submit"
                                                                            class="action-btn btn-primary"
                                                                            style="height: 42px;">Create
                                                                            Election</button>
                                                                    </form>

                                                                    <!-- Elections List -->
                                                                    <div style="overflow-x: auto;">
                                                                        <table class="admin-table">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th style="width: 50px;">ID</th>
                                                                                    <th>Title / Status</th>
                                                                                    <th>Publication</th>
                                                                                    <th>Actions</th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                                <% for (Election e : elections) { %>
                                                                                    <tr>
                                                                                        <td>#<%= e.getId() %>
                                                                                        </td>
                                                                                        <td>
                                                                                            <div
                                                                                                style="font-weight: 600; color: #0f172a;">
                                                                                                <%= e.getTitle() %>
                                                                                            </div>
                                                                                            <div
                                                                                                style="margin-top: 4px;">
                                                                                                <span
                                                                                                    class="status-badge status-<%= e.getStatus() %>">
                                                                                                    <%= e.getStatus() %>
                                                                                                </span>
                                                                                            </div>
                                                                                        </td>
                                                                                        <td>
                                                                                            <% if (e.isPublished()) { %>
                                                                                                <span
                                                                                                    style="color: #166534; font-weight: 500;">✓
                                                                                                    Published</span>
                                                                                                <% } else { %>
                                                                                                    <form action="admin"
                                                                                                        method="post"
                                                                                                        style="display:inline;">
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="action"
                                                                                                            value="publishResults">
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="electionId"
                                                                                                            value="<%= e.getId() %>">
                                                                                                        <button
                                                                                                            type="submit"
                                                                                                            class="action-btn btn-primary btn-sm">Publish
                                                                                                            Results</button>
                                                                                                    </form>
                                                                                                    <% } %>
                                                                                        </td>
                                                                                        <td>
                                                                                            <div class="action-group">
                                                                                                <% if
                                                                                                    ("OPEN".equals(e.getStatus()))
                                                                                                    { %>
                                                                                                    <form action="admin"
                                                                                                        method="post"
                                                                                                        style="margin:0;">
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="action"
                                                                                                            value="closeElection">
                                                                                                        <input
                                                                                                            type="hidden"
                                                                                                            name="electionId"
                                                                                                            value="<%= e.getId() %>">
                                                                                                        <button
                                                                                                            type="submit"
                                                                                                            name="status"
                                                                                                            value="ENDED"
                                                                                                            class="action-btn btn-success"
                                                                                                            style="margin-right:4px;">End</button>
                                                                                                        <button
                                                                                                            type="submit"
                                                                                                            name="status"
                                                                                                            value="ABORTED"
                                                                                                            class="action-btn btn-warning">Abort</button>
                                                                                                    </form>
                                                                                                    <% } %>

                                                                                                        <form
                                                                                                            action="admin"
                                                                                                            method="post"
                                                                                                            style="margin:0;"
                                                                                                            onsubmit="return confirm('Delete election? This will remove all candidates and votes.');">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="action"
                                                                                                                value="deleteElection">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="electionId"
                                                                                                                value="<%= e.getId() %>">
                                                                                                            <button
                                                                                                                type="submit"
                                                                                                                class="action-btn btn-danger">Delete</button>
                                                                                                        </form>
                                                                                            </div>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <% } %>
                                                                            </tbody>
                                                                        </table>
                                                                    </div>
                                                                </div>

                                                                <!-- 2. Candidates Management -->
                                                                <div class="section-card">
                                                                    <div class="section-header">
                                                                        <h2>Candidates</h2>
                                                                    </div>

                                                                    <!-- Add Candidate Form -->
                                                                    <form action="admin" method="post"
                                                                        class="inline-form">
                                                                        <input type="hidden" name="action"
                                                                            value="addCandidate">
                                                                        <div class="form-group">
                                                                            <label>Select Election</label>
                                                                            <select name="electionId" class="form-input"
                                                                                required>
                                                                                <option value="" disabled selected>
                                                                                    Choose Election...</option>
                                                                                <% for (Election e : elections) { %>
                                                                                    <% if ("OPEN".equals(e.getStatus()))
                                                                                        { %>
                                                                                        <option
                                                                                            value="<%= e.getId() %>">
                                                                                            <%= e.getTitle() %>
                                                                                        </option>
                                                                                        <% } %>
                                                                                            <% } %>
                                                                            </select>
                                                                        </div>
                                                                        <div class="form-group">
                                                                            <label>Candidate Name</label>
                                                                            <input type="text" name="name"
                                                                                class="form-input"
                                                                                placeholder="Full Name" required>
                                                                        </div>
                                                                        <div class="form-group">
                                                                            <label>Position</label>
                                                                            <input type="text" name="position"
                                                                                class="form-input"
                                                                                placeholder="e.g. Chair" required>
                                                                        </div>
                                                                        <button type="submit"
                                                                            class="action-btn btn-primary"
                                                                            style="height: 42px;">Add Candidate</button>
                                                                    </form>

                                                                    <!-- Candidates List -->
                                                                    <div style="max-height: 500px; overflow-y: auto;">
                                                                        <table class="admin-table">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th>Name</th>
                                                                                    <th>Position</th>
                                                                                    <th>Election ID</th>
                                                                                    <th style="width: 180px;">Actions
                                                                                    </th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                                <% for (Candidate c : allCandidates) {
                                                                                    %>
                                                                                    <tr>
                                                                                        <form action="admin"
                                                                                            method="post">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="updateCandidate">
                                                                                            <input type="hidden"
                                                                                                name="candidateId"
                                                                                                value="<%= c.getId() %>">

                                                                                            <td>
                                                                                                <input type="text"
                                                                                                    name="name"
                                                                                                    value="<%= c.getName() %>"
                                                                                                    class="edit-input">
                                                                                            </td>
                                                                                            <td>
                                                                                                <input type="text"
                                                                                                    name="position"
                                                                                                    value="<%= c.getPosition() %>"
                                                                                                    class="edit-input">
                                                                                            </td>
                                                                                            <td style="color: #64748b;">
                                                                                                #<%= c.getElectionId()
                                                                                                    %>
                                                                                            </td>
                                                                                            <td>
                                                                                                <div
                                                                                                    class="action-group">
                                                                                                    <button
                                                                                                        type="submit"
                                                                                                        class="action-btn btn-primary btn-sm">Update</button>
                                                                                                    <button
                                                                                                        type="submit"
                                                                                                        formaction="admin?action=deleteCandidate&candidateId=<%= c.getId() %>"
                                                                                                        class="action-btn btn-danger btn-sm"
                                                                                                        formnovalidate>Delete</button>
                                                                                                </div>
                                                                                            </td>
                                                                                        </form>
                                                                                    </tr>
                                                                                    <% } %>
                                                                            </tbody>
                                                                        </table>
                                                                    </div>
                                                                </div>

                                                            </div>

                                                            <!-- Right Column: Audit Logs -->
                                                            <div class="sidebar">
                                                                <div class="section-card"
                                                                    style="position: sticky; top: 2rem;">
                                                                    <div class="section-header">
                                                                        <h2>Audit Logs</h2>
                                                                    </div>
                                                                    <div style="max-height: 600px; overflow-y: auto;">
                                                                        <table class="admin-table log-table">
                                                                            <thead>
                                                                                <tr>
                                                                                    <th>Time</th>
                                                                                    <th>Action</th>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody>
                                                                                <% for (AuditLog log : logs) { %>
                                                                                    <tr>
                                                                                        <td
                                                                                            style="white-space: nowrap; color: #64748b;">
                                                                                            <%= log.getTimestamp().toString().replace("T", " "
                                                                                                ).substring(0, 16) %>
                                                                                        </td>
                                                                                        <td>
                                                                                            <%= log.getAction() %>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <% } %>
                                                                            </tbody>
                                                                        </table>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                </body>

                                                </html>