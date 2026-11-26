package com.phishing.service;

import com.phishing.model.ScanResult;
import java.util.ArrayList;
import java.util.List;

public class URLAnalyzer {

    public ScanResult analyzeURL(String url) {
        int score = 0;
        List<String> reasons = new ArrayList<>();
        String lowerUrl = url.toLowerCase().trim();

        if (!lowerUrl.startsWith("https://")) {
            score += 20;
            reasons.add("Does not use HTTPS");
        }
        if (lowerUrl.length() > 75) {
            score += 15;
            reasons.add("Unusually long URL (>75 chars)");
        }
        if (lowerUrl.contains("@")) {
            score += 25;
            reasons.add("Contains '@' symbol (possible redirect trick)");
        }
        if (lowerUrl.matches(".*\\d+\\.\\d+\\.\\d+\\.\\d+.*")) {
            score += 30;
            reasons.add("Uses IP address instead of domain name");
        }

        String[] suspiciousWords = {"login", "verify", "update", "secure", "account", "banking", "free", "signin"};
        for (String word : suspiciousWords) {
            if (lowerUrl.contains(word)) {
                score += 15;
                reasons.add("Contains suspicious keyword: '" + word + "'");
                break;
            }
        }

        if (lowerUrl.chars().filter(ch -> ch == '-').count() > 3) {
            score += 10;
            reasons.add("Multiple hyphens in URL");
        }

        if (score > 100) score = 100;

        String riskLevel;
        if (score >= 60) {
            riskLevel = "HIGH";
        } else if (score >= 30) {
            riskLevel = "MEDIUM";
        } else {
            riskLevel = "LOW";
        }

        String reasonsText = reasons.isEmpty() ? "No suspicious patterns detected" : String.join("; ", reasons);
        return new ScanResult(url, score, riskLevel, reasonsText);
    }
}