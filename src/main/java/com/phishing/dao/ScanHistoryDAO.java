package com.phishing.dao;

import com.phishing.model.ScanResult;
import com.phishing.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ScanHistoryDAO {

    public boolean saveScanResult(ScanResult result) {
        String sql = "INSERT INTO url_scans (scanned_url, risk_score, risk_level, detection_reasons) VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, result.getScannedUrl());
            stmt.setInt(2, result.getRiskScore());
            stmt.setString(3, result.getRiskLevel());
            stmt.setString(4, result.getDetectionReasons());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<ScanResult> getAllScans() {
        List<ScanResult> scans = new ArrayList<>();
        String sql = "SELECT * FROM url_scans ORDER BY scan_date DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                ScanResult result = new ScanResult();
                result.setId(rs.getInt("id"));
                result.setScannedUrl(rs.getString("scanned_url"));
                result.setRiskScore(rs.getInt("risk_score"));
                result.setRiskLevel(rs.getString("risk_level"));
                result.setDetectionReasons(rs.getString("detection_reasons"));
                result.setScanDate(rs.getTimestamp("scan_date"));
                scans.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scans;
    }
}
