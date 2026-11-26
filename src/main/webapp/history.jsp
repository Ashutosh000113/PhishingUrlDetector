<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.phishing.model.ScanResult" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Scan History - PhishGuard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="logo">🛡️ Phish<span>Guard</span></a>
        <div class="nav-menu">
            <a href="index.jsp" class="nav-link">Scanner</a>
            <a href="scan" class="nav-link active">Scan History</a>
        </div>
    </nav>

    <main class="main-wrapper">
        <div class="container wide">
            <div class="hero-header">
                <h1>Scan History Dashboard</h1>
                <p class="subtitle">Search, filter, and review all previously analyzed URLs.</p>
            </div>

            <%
                List<ScanResult> history = (List<ScanResult>) request.getAttribute("scanHistory");
                int total = 0, highCount = 0, medCount = 0, lowCount = 0;
                if (history != null) {
                    total = history.size();
                    for (ScanResult s : history) {
                        if ("HIGH".equalsIgnoreCase(s.getRiskLevel())) highCount++;
                        else if ("MEDIUM".equalsIgnoreCase(s.getRiskLevel())) medCount++;
                        else lowCount++;
                    }
                }
            %>

            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-value" style="color: #38bdf8;"><%= total %></div>
                    <div class="stat-label">Total Scans</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" style="color: #ef4444;"><%= highCount %></div>
                    <div class="stat-label">High Risk</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" style="color: #f59e0b;"><%= medCount %></div>
                    <div class="stat-label">Medium Risk</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value" style="color: #22c55e;"><%= lowCount %></div>
                    <div class="stat-label">Low Risk</div>
                </div>
            </div>

            <% if (history != null && !history.isEmpty()) { %>
                <div class="toolbar">
                    <div class="search-box">
                        <input type="text" id="historySearch" placeholder="Search by URL or reason...">
                    </div>
                    <div class="filter-group">
                        <button type="button" class="filter-btn active" data-filter="ALL">All</button>
                        <button type="button" class="filter-btn" data-filter="HIGH">High</button>
                        <button type="button" class="filter-btn" data-filter="MEDIUM">Medium</button>
                        <button type="button" class="filter-btn" data-filter="LOW">Low</button>
                    </div>
                </div>

                <div class="table-responsive">
                    <table id="historyTable">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Scanned URL</th>
                                <th>Score</th>
                                <th>Risk Level</th>
                                <th>Detection Reasons</th>
                                <th>Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (ScanResult scan : history) {
                                String lvl = scan.getRiskLevel() != null ? scan.getRiskLevel().toUpperCase() : "LOW";
                            %>
                                <tr data-risk="<%= lvl %>">
                                    <td>#<%= scan.getId() %></td>
                                    <td class="url-cell"><%= scan.getScannedUrl() %></td>
                                    <td><strong><%= scan.getRiskScore() %></strong>/100</td>
                                    <td><span class="badge <%= lvl.toLowerCase() %>"><%= lvl %></span></td>
                                    <td><%= scan.getDetectionReasons() %></td>
                                    <td><%= scan.getScanDate() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <p style="text-align: center; color: #94a3b8; margin: 30px 0;">No scans recorded yet. Start by scanning a URL!</p>
            <% } %>

            <div class="nav-links">
                <a href="index.jsp" class="btn-primary">🔍 New Scan</a>
            </div>
        </div>
    </main>

    <script src="js/script.js"></script>
</body>
</html>