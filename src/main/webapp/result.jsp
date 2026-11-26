<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.phishing.model.ScanResult" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Scan Result - PhishGuard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="logo">🛡️ Phish<span>Guard</span></a>
        <div class="nav-menu">
            <a href="index.jsp" class="nav-link">Scanner</a>
            <a href="scan" class="nav-link">Scan History</a>
        </div>
    </nav>

    <main class="main-wrapper">
        <div class="container">
            <div class="hero-header">
                <h1>Security Analysis Report</h1>
            </div>

            <%
                ScanResult result = (ScanResult) request.getAttribute("scanResult");
                if (result != null) {
                    String riskLevel = result.getRiskLevel() != null ? result.getRiskLevel() : "LOW";
                    String levelClass = riskLevel.toLowerCase();
                    int score = result.getRiskScore();
                    String[] reasons = result.getDetectionReasons() != null
                            ? result.getDetectionReasons().split(";\\s*")
                            : new String[]{"No suspicious patterns detected"};
            %>
                <div class="score-section">
                    <div class="score-header">
                        <div>
                            <div style="font-size: 13px; color: #94a3b8;">RISK SCORE</div>
                            <div class="score-number"><%= score %> <span style="font-size: 16px; color: #94a3b8;">/ 100</span></div>
                        </div>
                        <span class="badge <%= levelClass %>"><%= riskLevel %> RISK</span>
                    </div>

                    <div class="progress-track">
                        <div class="progress-fill <%= levelClass %>" style="width: <%= score %>%;"></div>
                    </div>

                    <div class="url-box">
                        <span id="scannedUrlText"><%= result.getScannedUrl() %></span>
                        <button type="button" id="copyUrlBtn" class="icon-btn">Copy</button>
                    </div>
                </div>

                <h3 style="font-size: 15px; color: #38bdf8; margin-bottom: 8px;">Detection Breakdown</h3>
                <ul class="reasons-list">
                    <% for (String reason : reasons) { %>
                        <li><%= reason %></li>
                    <% } %>
                </ul>

                <div class="recommendation-box <%= levelClass %>">
                    <% if ("HIGH".equals(riskLevel)) { %>
                        <strong>⚠️ Danger:</strong> This URL shows strong phishing indicators. Do not enter passwords, OTPs, or payment details on this site.
                    <% } else if ("MEDIUM".equals(riskLevel)) { %>
                        <strong>⚡ Caution:</strong> Some suspicious patterns were found. Verify the domain carefully before interacting with this page.
                    <% } else { %>
                        <strong>✅ Looks Safe:</strong> No major phishing patterns were detected, though you should always stay cautious with unknown links.
                    <% } %>
                </div>
            <%
                } else {
            %>
                <p style="text-align: center; color: #94a3b8;">No scan result found. Please scan a URL first.</p>
            <%
                }
            %>

            <div class="nav-links">
                <a href="index.jsp" class="btn-primary">🔍 Scan Another URL</a>
                <a href="scan" class="btn-secondary">📜 View Scan History</a>
            </div>
        </div>
    </main>

    <script src="js/script.js"></script>
</body>
</html>