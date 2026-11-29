<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.voting.dao.ElectionDAO" %>
        <%@ page import="com.voting.dao.VoteDAO" %>
            <%@ page import="com.voting.dao.CandidateDAO" %>
                <%@ page import="com.voting.model.Election" %>
                    <%@ page import="com.voting.model.User" %>
                        <%@ page import="com.voting.model.Candidate" %>
                            <%@ page import="java.util.List" %>
                                <%@ page import="java.util.Map" %>
                                    <%@ page import="java.util.stream.Collectors" %>
                                        <%@ page import="java.util.ArrayList" %>
                                            <% String electionIdStr=request.getParameter("electionId"); if
                                                (electionIdStr==null) { response.sendRedirect("index.jsp"); return; }
                                                int electionId=Integer.parseInt(electionIdStr); ElectionDAO
                                                electionDAO=new ElectionDAO(); Election
                                                election=electionDAO.getElectionById(electionId); if (election==null) {
                                                response.sendRedirect("index.jsp"); return; } User user=(User)
                                                session.getAttribute("user"); VoteDAO voteDAO=new VoteDAO();
                                                CandidateDAO candidateDAO=new CandidateDAO(); List<Candidate> candidates
                                                = candidateDAO.getCandidatesByElection(electionId);

                                                // Group candidates by position
                                                Map<String, List<Candidate>> candidatesByPosition = candidates.stream()
                                                    .collect(Collectors.groupingBy(Candidate::getPosition));
                                                    %>
                                                    <!DOCTYPE html>
                                                    <html>

                                                    <head>
                                                        <title>Vote: <%= election.getTitle() %>
                                                        </title>
                                                        <link rel="stylesheet" type="text/css" href="css/style.css">
                                                        <meta name="viewport"
                                                            content="width=device-width, initial-scale=1.0">
                                                    </head>

                                                    <body>
                                                        <div class="main-container">
                                                            <header>
                                                                <a href="index.jsp"
                                                                    style="float:left; text-decoration:none; color: var(--primary-color);">←
                                                                    Back to Hub</a>
                                                                <% if (user !=null) { %>
                                                                    <a href="logout"
                                                                        style="float:right; text-decoration:none; color: red;">Logout
                                                                        (<%= user.getUsername() %>)</a>
                                                                    <% } %>
                                                                        <h1>
                                                                            <%= election.getTitle() %>
                                                                        </h1>
                                                                        <p>
                                                                            <%= election.getDescription() %>
                                                                        </p>
                                                            </header>

                                                            <div
                                                                style="display: flex; flex-wrap: wrap; gap: 2rem; justify-content: center;">

                                                                <!-- Context Aware Panel -->
                                                                <div class="card" style="flex: 2; min-width: 350px;">
                                                                    <% if (user==null) { %>
                                                                        <!-- Login Form -->
                                                                        <h2>Student Login</h2>
                                                                        <p style="color: var(--text-muted);">Login to
                                                                            cast your vote for this event.</p>

                                                                        <% String error=request.getParameter("error");
                                                                            if (error !=null) { %>
                                                                            <p style="color: red;">
                                                                                <%= error %>
                                                                            </p>
                                                                            <% } %>

                                                                                <form action="login" method="post">
                                                                                    <input type="hidden" name="redirect"
                                                                                        value="election_login.jsp?electionId=<%= electionId %>">
                                                                                    <input type="text" name="username"
                                                                                        placeholder="Username" required>
                                                                                    <input type="password"
                                                                                        name="password"
                                                                                        placeholder="Password" required>
                                                                                    <button type="submit"
                                                                                        class="btn">Login to
                                                                                        Vote</button>
                                                                                </form>
                                                                                <p
                                                                                    style="text-align:center; margin-top:1rem; font-size:0.9rem;">
                                                                                    Demo: student1 / pass123</p>

                                                                                <% } else { %>
                                                                                    <!-- Voting Options Grouped by Position -->
                                                                                    <h2>Cast Your Vote</h2>

                                                                                    <div
                                                                                        style="background: #eff6ff; border: 1px solid #bfdbfe; padding: 1rem; border-radius: 8px; margin-bottom: 2rem; color: #1e3a8a;">
                                                                                        <strong>Logged in as:</strong>
                                                                                        <%= user.getUsername() %> (<%=
                                                                                                user.getRole() %>) <br>
                                                                                                <a href="logout"
                                                                                                    style="color: #2563eb; text-decoration: underline; font-size: 0.9rem;">Not
                                                                                                    you? Logout</a>
                                                                                    </div>

                                                                                    <% String
                                                                                        error=request.getParameter("error");
                                                                                        if (error !=null) { %>
                                                                                        <p style="color: red;">
                                                                                            <%= error %>
                                                                                        </p>
                                                                                        <% } %>
                                                                                            <% String
                                                                                                success=request.getParameter("success");
                                                                                                if (success !=null) { %>
                                                                                                <p
                                                                                                    style="color: green;">
                                                                                                    <%= success %>
                                                                                                </p>
                                                                                                <% } %>

                                                                                                    <% if
                                                                                                        (candidatesByPosition.isEmpty())
                                                                                                        { %>
                                                                                                        <div
                                                                                                            style="text-align: center; padding: 2rem; background: #f8fafc; border-radius: 8px; color: #64748b;">
                                                                                                            <h3
                                                                                                                style="margin-top: 0;">
                                                                                                                No
                                                                                                                Candidates
                                                                                                                Yet</h3>
                                                                                                            <p>There are
                                                                                                                no
                                                                                                                candidates
                                                                                                                registered
                                                                                                                for this
                                                                                                                election
                                                                                                                at the
                                                                                                                moment.
                                                                                                            </p>
                                                                                                            <% if
                                                                                                                ("ADMIN".equals(user.getRole()))
                                                                                                                { %>
                                                                                                                <a href="admin_dashboard.jsp"
                                                                                                                    class="btn"
                                                                                                                    style="width: auto; margin-top: 1rem; background: var(--accent-color); color: var(--primary-color);">Manage
                                                                                                                    Candidates</a>
                                                                                                                <% } %>
                                                                                                        </div>
                                                                                                        <% } %>

                                                                                                            <% for
                                                                                                                (String
                                                                                                                position
                                                                                                                :
                                                                                                                candidatesByPosition.keySet())
                                                                                                                {
                                                                                                                boolean
                                                                                                                hasVotedForThisPos=voteDAO.hasVotedForPosition(user.getId(),
                                                                                                                electionId,
                                                                                                                position);
                                                                                                                %>
                                                                                                                <div
                                                                                                                    style="margin-bottom: 2rem; border-bottom: 1px solid var(--border-color); padding-bottom: 1rem;">
                                                                                                                    <h3
                                                                                                                        style="color: var(--primary-color); text-transform: uppercase;">
                                                                                                                        Role:
                                                                                                                        <%= position
                                                                                                                            %>
                                                                                                                    </h3>

                                                                                                                    <% if
                                                                                                                        (hasVotedForThisPos)
                                                                                                                        {
                                                                                                                        %>
                                                                                                                        <div
                                                                                                                            style="padding: 1rem; background-color: #f0fdf4; border: 1px solid #bbf7d0; border-radius: 6px; color: #166534;">
                                                                                                                            ✅
                                                                                                                            You
                                                                                                                            have
                                                                                                                            voted
                                                                                                                            for
                                                                                                                            <strong>
                                                                                                                                <%= position
                                                                                                                                    %>
                                                                                                                            </strong>.
                                                                                                                        </div>
                                                                                                                        <% } else
                                                                                                                            {
                                                                                                                            %>
                                                                                                                            <div
                                                                                                                                style="display: grid; gap: 1rem;">
                                                                                                                                <% for
                                                                                                                                    (Candidate
                                                                                                                                    c
                                                                                                                                    :
                                                                                                                                    candidatesByPosition.get(position))
                                                                                                                                    {
                                                                                                                                    %>
                                                                                                                                    <form
                                                                                                                                        action="vote"
                                                                                                                                        method="post"
                                                                                                                                        style="margin:0;">
                                                                                                                                        <input
                                                                                                                                            type="hidden"
                                                                                                                                            name="candidateId"
                                                                                                                                            value="<%= c.getId() %>">
                                                                                                                                        <input
                                                                                                                                            type="hidden"
                                                                                                                                            name="electionId"
                                                                                                                                            value="<%= electionId %>">
                                                                                                                                        <button
                                                                                                                                            type="submit"
                                                                                                                                            class="card"
                                                                                                                                            style="width:100%; text-align:left; cursor:pointer; display:flex; justify-content:space-between; align-items:center; padding: 1rem; border: 1px solid var(--border-color);">
                                                                                                                                            <div>
                                                                                                                                                <h3
                                                                                                                                                    style="margin:0;">
                                                                                                                                                    <%= c.getName()
                                                                                                                                                        %>
                                                                                                                                                </h3>
                                                                                                                                                <p
                                                                                                                                                    style="margin:0; color:var(--text-muted);">
                                                                                                                                                    <%= c.getPosition()
                                                                                                                                                        %>
                                                                                                                                                </p>
                                                                                                                                            </div>
                                                                                                                                            <span
                                                                                                                                                class="btn"
                                                                                                                                                style="width:auto; padding:0.5rem 1rem; margin:0;">Vote</span>
                                                                                                                                        </button>
                                                                                                                                    </form>
                                                                                                                                    <% }
                                                                                                                                        %>
                                                                                                                            </div>
                                                                                                                            <% }
                                                                                                                                %>
                                                                                                                </div>
                                                                                                                <% } %>
                                                                                                                    <% }
                                                                                                                        %>
                                                                </div>

                                                                <!-- Live Stats Panel -->
                                                                <div class="card"
                                                                    style="flex: 1; min-width: 300px; height: fit-content; position: sticky; top: 20px;">
                                                                    <h2>Live Standings</h2>
                                                                    <div id="liveStats">Loading...</div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <script>
                                                            function loadStats() {
                                                                fetch('api/results')
                                                                    .then(res => res.json())
                                                                    .then(data => {
                                                                        // Filter for THIS election
                                                                        const election = data.find(e => e.id == <%= electionId %>);
                                                                        if (!election) return;

                                                                        const div = document.getElementById('liveStats');
                                                                        let html = '';

                                                                        // Group stats by Position (Client-side grouping)
                                                                        const candidates = election.candidates;
                                                                        const positions = [...new Set(candidates.map(c => c.position))];

                                                                        positions.forEach(pos => {
                                                                            html += `<h4 style="margin-top:1.5rem; margin-bottom:0.5rem; border-bottom: 2px solid var(--accent-color); display:inline-block;">\${pos}</h4><ul style="list-style:none; padding:0;">`;

                                                                            // Filter candidates for this position
                                                                            const posCandidates = candidates.filter(c => c.position === pos).sort((a, b) => b.voteCount - a.voteCount);
                                                                            const totalVotes = posCandidates.reduce((acc, c) => acc + c.voteCount, 0);

                                                                            posCandidates.forEach(c => {
                                                                                const percent = totalVotes > 0 ? (c.voteCount / totalVotes) * 100 : 0;
                                                                                html += `
                                <li style="margin-bottom: 1rem;">
                                    <div style="display:flex; justify-content:space-between; font-size: 0.9rem;">
                                        <strong>\${c.name}</strong>
                                        <span>\${c.voteCount}</span>
                                    </div>
                                    <div style="background:#e2e8f0; height:6px; border-radius:4px; margin-top:4px;">
                                        <div style="background:var(--primary-color); width:\${Math.max(percent, 0)}%; height:100%; border-radius:4px; transition: width 0.5s;"></div>
                                    </div>
                                </li>
                            `;
                                                                            });
                                                                            html += '</ul>';
                                                                        });

                                                                        div.innerHTML = html;
                                                                    });
                                                            }
                                                            loadStats();
                                                            setInterval(loadStats, 3000);
                                                        </script>
                                                    </body>

                                                    </html>