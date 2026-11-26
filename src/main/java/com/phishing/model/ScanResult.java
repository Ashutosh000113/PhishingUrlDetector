package com.phishing.model;

import java.sql.Timestamp;

public class ScanResult {
    private int id;
    private String scannedUrl;
    private int riskScore;
    private String riskLevel;
    private String detectionReasons;
    private Timestamp scanDate;

    public ScanResult() {}

    public ScanResult(String scannedUrl, int riskScore, String riskLevel, String detectionReasons) {
        this.scannedUrl = scannedUrl;
        this.riskScore = riskScore;
        this.riskLevel = riskLevel;
        this.detectionReasons = detectionReasons;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getScannedUrl() { return scannedUrl; }
    public void setScannedUrl(String scannedUrl) { this.scannedUrl = scannedUrl; }

    public int getRiskScore() { return riskScore; }
    public void setRiskScore(int riskScore) { this.riskScore = riskScore; }

    public String getRiskLevel() { return riskLevel; }
    public void setRiskLevel(String riskLevel) { this.riskLevel = riskLevel; }

    public String getDetectionReasons() { return detectionReasons; }
    public void setDetectionReasons(String detectionReasons) { this.detectionReasons = detectionReasons; }

    public Timestamp getScanDate() { return scanDate; }
    public void setScanDate(Timestamp scanDate) { this.scanDate = scanDate; }
}