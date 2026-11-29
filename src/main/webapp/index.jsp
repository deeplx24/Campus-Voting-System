<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.voting.dao.ElectionDAO" %>
        <%@ page import="com.voting.model.Election" %>
            <%@ page import="java.util.List" %>
                <% ElectionDAO electionDAO=new ElectionDAO(); List<Election> elections = electionDAO.getAllElections();
                    %>
                    <!DOCTYPE html>
                    <html>

                    <head>
                        <title>Campus Voting Portal</title>
                        <link rel="stylesheet" type="text/css" href="css/style.css">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <style>
                            .ended-section {
                                margin-top: 3rem;
                                border-top: 2px dashed #e2e8f0;
                                padding-top: 2rem;
                            }

                            .ended-card {
                                border-left: 5px solid #64748b;
                                background: #f8fafc;
                            }

                            .ended-card h3 {
                                color: #475569;
                            }

                            /* Modal for Results */
                            .result-modal-content {
                                background: white;
                                padding: 0;
                                border-radius: 12px;
                                width: 95%;
                                /* Wider for tables */
                                max-width: 600px;
                                position: relative;
                                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
                                max-height: 80vh;
                                overflow-y: auto;
                            }

                            .result-header {
                                background: #002147;
                                color: white;
                                padding: 1.5rem;
                                border-radius: 12px 12px 0 0;
                            }

                            .result-body {
                                padding: 1.5rem;
                            }

                            .winner-card {
                                background: #fefce8;
                                border: 1px solid #fdb913;
                                padding: 1rem;
                                border-radius: 8px;
                                margin-bottom: 1rem;
                                display: flex;
                                align-items: center;
                                gap: 1rem;
                            }

                            .trophy {
                                font-size: 2rem;
                            }
                        </style>
                    </head>

                    <body>
                        <div class="main-container">
                            <header>
                                <div style="display: flex; justify-content: space-between; align-items: center;">
                                    <div style="text-align: left;">
                                        <h1 style="margin-bottom: 0; font-size: 3rem; color: var(--primary-color);">
                                            AMIVOTES</h1>
                                        <p style="margin-top: 5px; font-weight: 600; color: var(--text-color);">Amity
                                            University Kolkata Campus Elections Hub</p>
                                    </div>
                                    <button class="btn"
                                        style="width: auto; background-color: var(--accent-color); color: var(--primary-color);"
                                        onclick="openAdminLogin()">Admin Portal</button>
                                </div>
                            </header>

                            <!-- Animated Slider -->
                            <div class="slider-container" id="resultsSlider">
                                <div class="slide active">
                                    <div class="slide-content">
                                        <h3>Loading Live Updates...</h3>
                                    </div>
                                </div>
                            </div>

                            <!-- Active Events Section -->
                            <section>
                                <h2>Active Events</h2>
                                <div class="events-grid">
                                    <% boolean hasActive=false; for (Election e : elections) { if
                                        ("OPEN".equals(e.getStatus())) { hasActive=true; %>
                                        <div class="event-card"
                                            onclick="location.href='election_login.jsp?electionId=<%= e.getId() %>'">
                                            <h3>
                                                <%= e.getTitle() %>
                                            </h3>
                                            <p>
                                                <%= e.getDescription() %>
                                            </p>
                                            <div style="margin-top: 1rem;">
                                                <% if(e.getEndTime() !=null) { %>
                                                    <span
                                                        style="font-size: 0.8rem; color: #dc2626; background: #fee2e2; padding: 2px 6px; border-radius: 4px;">
                                                        Ends: <%= e.getEndTime().toString().substring(0, 16) %>
                                                    </span>
                                                    <% } else { %>
                                                        <span
                                                            style="color: green; font-weight: bold; font-size: 0.9rem;">●
                                                            Live</span>
                                                        <% } %>
                                            </div>
                                        </div>
                                        <% } } if (!hasActive) { %>
                                            <p style="color: gray; font-style: italic;">No active elections at the
                                                moment.</p>
                                            <% } %>
                                </div>
                            </section>

                            <!-- Recently Ended Section -->
                            <section class="ended-section">
                                <h2>Recently Ended</h2>
                                <div class="events-grid">
                                    <% boolean hasEnded=false; for (Election e : elections) { if
                                        ("ENDED".equals(e.getStatus())) { hasEnded=true; %>
                                        <div class="event-card ended-card">
                                            <h3>
                                                <%= e.getTitle() %>
                                            </h3>
                                            <p>
                                                <%= e.getDescription() %>
                                            </p>

                                            <% if (e.isPublished()) { %>
                                                <button class="btn" onclick="showResults(<%= e.getId() %>)"
                                                    style="margin-top: 0.5rem; background: #2563eb; color: white; width: auto; font-size: 0.9rem;">Show
                                                    Result</button>
                                                <% } else { %>
                                                    <button class="btn" disabled
                                                        style="margin-top: 0.5rem; background: #cbd5e1; color: #64748b; cursor: not-allowed; width: auto; font-size: 0.9rem;">Results
                                                        Pending</button>
                                                    <% } %>
                                        </div>
                                        <% } } if (!hasEnded) { %>
                                            <p style="color: gray;">No ended elections history.</p>
                                            <% } %>
                                </div>
                            </section>
                        </div>

                        <!-- Admin Login Modal -->
                        <div id="adminLoginModal" class="modal">
                            <div class="modal-content">
                                <span class="close-btn" onclick="closeAdminLogin()">&times;</span>
                                <h2 style="text-align: center;">Admin Login</h2>
                                <form action="login" method="post">
                                    <input type="hidden" name="role" value="ADMIN">
                                    <input type="text" name="username" placeholder="Username (admin)" required>
                                    <input type="password" name="password" placeholder="Password (admin123)" required>
                                    <button type="submit" class="btn">Login</button>
                                </form>
                            </div>
                        </div>

                        <!-- Result Modal -->
                        <div id="resultModal" class="modal">
                            <div class="result-modal-content">
                                <span class="close-btn" onclick="closeResultModal()"
                                    style="color: white; top: 1rem; right: 1rem;">&times;</span>
                                <div class="result-header">
                                    <h2 id="modalElectionTitle" style="color: white; border: none; margin: 0;">Election
                                        Results</h2>
                                </div>
                                <div class="result-body" id="modalResultBody">
                                    <!-- Content injected by JS -->
                                    <p>Loading...</p>
                                </div>
                            </div>
                        </div>

                        <script>
                            // Modal Logic
                            function openAdminLogin() { document.getElementById('adminLoginModal').style.display = 'flex'; }
                            function closeAdminLogin() { document.getElementById('adminLoginModal').style.display = 'none'; }

                            function closeResultModal() { document.getElementById('resultModal').style.display = 'none'; }

                            window.onclick = function (e) {
                                if (e.target == document.getElementById('adminLoginModal')) closeAdminLogin();
                                if (e.target == document.getElementById('resultModal')) closeResultModal();
                            }

                            // --- Result Display Logic ---
                            function showResults(electionId) {
                                document.getElementById('resultModal').style.display = 'flex';
                                document.getElementById('modalResultBody').innerHTML = '<p>Loading results...</p>';

                                fetch('api/results')
                                    .then(res => res.json())
                                    .then(data => {
                                        // Filter for specific election
                                        const election = data.find(e => e.id === electionId);
                                        if (!election) {
                                            document.getElementById('modalResultBody').innerHTML = '<p>Error loading results.</p>';
                                            return;
                                        }

                                        document.getElementById('modalElectionTitle').innerText = election.title;

                                        if (!election.candidates || election.candidates.length === 0) {
                                            document.getElementById('modalResultBody').innerHTML = '<p>No candidates found.</p>';
                                            return;
                                        }

                                        // Group by Position
                                        const positions = {};
                                        election.candidates.forEach(c => {
                                            if (!positions[c.position]) positions[c.position] = [];
                                            positions[c.position].push(c);
                                        });

                                        let html = '';

                                        // Determine Winners per Position
                                        for (const [pos, candidates] of Object.entries(positions)) {
                                            // Sort descending by votes
                                            candidates.sort((a, b) => b.voteCount - a.voteCount);
                                            const winner = candidates[0];
                                            const isTie = candidates.length > 1 && candidates[0].voteCount === candidates[1].voteCount;

                                            html += `<h3 style="border-bottom: 2px solid #e2e8f0; padding-bottom: 0.5rem; margin-top: 1.5rem;">\${pos}</h3>`;

                                            // Winner Card
                                            if (winner.voteCount > 0) {
                                                html += `
                                <div class="winner-card">
                                    <div class="trophy">🏆</div>
                                    <div>
                                        <div style="font-weight: bold; font-size: 1.1rem; color: #b45309;">
                                            \${isTie ? "Tie: " + winner.name + " & others" : "Winner: " + winner.name}
                                        </div>
                                        <div style="color: #78350f;">\${winner.voteCount} Votes</div>
                                    </div>
                                </div>
                            `;
                                            } else {
                                                html += `<div style="background: #f1f5f9; padding: 10px; border-radius: 6px; margin-bottom: 10px;">No votes cast yet.</div>`;
                                            }

                                            // Full Table
                                            html += `
                            <table style="width: 100%; border-collapse: collapse; margin-top: 0.5rem;">
                                <tr style="background: #f8fafc; text-align: left;">
                                    <th style="padding: 8px; border-bottom: 1px solid #e2e8f0;">Candidate</th>
                                    <th style="padding: 8px; border-bottom: 1px solid #e2e8f0;">Votes</th>
                                </tr>
                        `;
                                            candidates.forEach(c => {
                                                html += `
                                <tr>
                                    <td style="padding: 8px; border-bottom: 1px solid #e2e8f0;">\${c.name} \${c.id === winner.id && c.voteCount > 0 ? '👑' : ''}</td>
                                    <td style="padding: 8px; border-bottom: 1px solid #e2e8f0; font-weight: bold;">\${c.voteCount}</td>
                                </tr>
                            `;
                                            });
                                            html += `</table>`;
                                        }

                                        document.getElementById('modalResultBody').innerHTML = html;
                                    })
                                    .catch(err => {
                                        console.error(err);
                                        document.getElementById('modalResultBody').innerHTML = '<p>Failed to load results.</p>';
                                    });
                            }

                            // Slider Animation (Preserved existing logic)
                            let slideIndex = 0;
                            function fetchAndAnimate() {
                                fetch('api/results')
                                    .then(res => res.json())
                                    .then(data => {
                                        window.electionData = data.filter(e => e.candidates.reduce((sum, c) => sum + c.voteCount, 0) > 0); // Only show active/voted elections in slider
                                    });
                            }

                            function showNextSlide() {
                                if (!window.electionData || window.electionData.length === 0) return;
                                const container = document.getElementById('resultsSlider');
                                if (!container) return; // guard

                                slideIndex++;
                                if (slideIndex >= window.electionData.length) slideIndex = 0;

                                const election = window.electionData[slideIndex];
                                // Simple logic: Find max vote candidate
                                let topCandidate = { name: "N/A", voteCount: 0 };
                                if (election.candidates.length > 0) {
                                    topCandidate = election.candidates.reduce((prev, current) => (prev.voteCount > current.voteCount) ? prev : current);
                                }

                                container.innerHTML = `
                <div class="slide active">
                    <div class="slide-content">
                        <h2 style="margin:0;">\${election.title}</h2>
                        <div style="display: flex; gap: 2rem; justify-content: center; margin-top: 1rem;">
                            <div>
                                <p style="margin:0; color: #64748b; font-size: 0.9rem;">Leading Candidate</p>
                                <h3 style="margin:0; color: #002147;">\${topCandidate.name}</h3>
                                <div style="font-weight:bold; color: #fdb913;">\${topCandidate.voteCount} Votes</div>
                            </div>
                        </div>
                    </div>
                </div>
            `;
                            }

                            fetchAndAnimate();
                            setInterval(fetchAndAnimate, 5000);
                            setInterval(showNextSlide, 3500);
                        </script>
                    </body>

                    </html>