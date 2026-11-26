package com.phishing.servlet;

import com.phishing.dao.ScanHistoryDAO;
import com.phishing.model.ScanResult;
import com.phishing.service.URLAnalyzer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/scan")
public class URLScanServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final URLAnalyzer analyzer = new URLAnalyzer();
    private final ScanHistoryDAO dao = new ScanHistoryDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String url = request.getParameter("url");

        if (url != null && !url.trim().isEmpty()) {
            ScanResult result = analyzer.analyzeURL(url.trim());
            dao.saveScanResult(result);
            request.setAttribute("scanResult", result);
            request.getRequestDispatcher("result.jsp").forward(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<ScanResult> history = dao.getAllScans();
        request.setAttribute("scanHistory", history);
        request.getRequestDispatcher("history.jsp").forward(request, response);
    }
}