<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PhishGuard - Phishing URL Detector</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="logo">🛡️ Phish<span>Guard</span></a>
        <div class="nav-menu">
            <a href="index.jsp" class="nav-link active">Scanner</a>
            <a href="scan" class="nav-link">Scan History</a>
        </div>
    </nav>

    <main class="main-wrapper">
        <div class="container">
            <div class="hero-header">
                <h1>Phishing URL Detector</h1>
                <p class="subtitle">Paste any suspicious link below to analyze its risk score and security indicators in real time.</p>
            </div>

            <form id="scanForm" action="scan" method="post">
                <div class="input-group">
                    <div class="input-wrapper">
                        <input type="text" id="urlInput" name="url" placeholder="https://example.com/login" autocomplete="off" required>
                        <div class="input-actions">
                            <button type="button" id="pasteBtn" class="icon-btn" title="Paste from clipboard">Paste</button>
                            <button type="button" id="clearBtn" class="icon-btn" title="Clear input">✕</button>
                        </div>
                    </div>
                    <button type="submit" id="scanBtn" class="btn-primary">🔍 Scan URL</button>
                </div>
            </form>

            <div id="liveHints" class="live-hints"></div>

            <div class="samples-box">
                <span>Try a sample:</span>
                <button type="button" class="sample-chip" data-url="https://www.google.com">Safe URL</button>
                <button type="button" class="sample-chip" data-url="http://secure-account-update.example.com/verify">Medium Risk</button>
                <button type="button" class="sample-chip" data-url="http://192.168.1.10/login-verify-banking@free-update-account.com">High Risk</button>
            </div>

            <div class="features-grid">
                <div class="feature-card">
                    <h3>🔒 Protocol & Domain</h3>
                    <p>Checks for missing HTTPS encryption and raw IP addresses disguised as domains.</p>
                </div>
                <div class="feature-card">
                    <h3>🎣 Keyword Analysis</h3>
                    <p>Flags deceptive phishing terms like login, verify, banking, and redirect tricks.</p>
                </div>
                <div class="feature-card">
                    <h3>📊 Database Logging</h3>
                    <p>Saves every scan with its score and timestamp to your MySQL history dashboard.</p>
                </div>
            </div>
        </div>
    </main>

    <script src="js/script.js"></script>
</body>
</html>