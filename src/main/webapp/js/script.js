document.addEventListener("DOMContentLoaded", function () {
    // --- 1. Scanner Page (index.jsp) ---
    const form = document.getElementById("scanForm");
    const urlInput = document.getElementById("urlInput");
    const scanBtn = document.getElementById("scanBtn");
    const clearBtn = document.getElementById("clearBtn");
    const pasteBtn = document.getElementById("pasteBtn");
    const liveHints = document.getElementById("liveHints");

    // Live URL pre-check hints as user types
    function updateLiveHints(val) {
        if (!liveHints) return;
        const url = val.trim().toLowerCase();
        if (!url) {
            liveHints.innerHTML = "";
            return;
        }

        let html = "";
        if (url.startsWith("https://")) {
            html += '<span class="hint-pill hint-ok">✓ HTTPS Detected</span>';
        } else {
            html += '<span class="hint-pill hint-warn">⚠ No HTTPS</span>';
        }

        if (url.length > 75) {
            html += '<span class="hint-pill hint-warn">⚠ Long URL (' + url.length + ' chars)</span>';
        }
        if (url.includes("@")) {
            html += '<span class="hint-pill hint-danger">✕ Contains @ Symbol</span>';
        }
        if (/\d+\.\d+\.\d+\.\d+/.test(url)) {
            html += '<span class="hint-pill hint-danger">✕ IP Address URL</span>';
        }
        liveHints.innerHTML = html;
    }

    if (urlInput) {
        urlInput.addEventListener("input", () => updateLiveHints(urlInput.value));
    }

    // Clear button
    if (clearBtn && urlInput) {
        clearBtn.addEventListener("click", () => {
            urlInput.value = "";
            updateLiveHints("");
            urlInput.focus();
        });
    }

    // Paste button
    if (pasteBtn && urlInput) {
        pasteBtn.addEventListener("click", async () => {
            try {
                const text = await navigator.clipboard.readText();
                urlInput.value = text;
                updateLiveHints(text);
            } catch (err) {
                alert("Clipboard permission denied. Please paste manually (Ctrl+V).");
            }
        });
    }

    // Quick-test sample chips
    document.querySelectorAll(".sample-chip").forEach(chip => {
        chip.addEventListener("click", () => {
            const sampleUrl = chip.getAttribute("data-url");
            urlInput.value = sampleUrl;
            updateLiveHints(sampleUrl);
            urlInput.focus();
        });
    });

    // Form submit animation
    if (form) {
        form.addEventListener("submit", function (e) {
            if (!urlInput.value.trim()) {
                e.preventDefault();
                alert("Please enter a valid URL to scan.");
                return;
            }
            scanBtn.innerHTML = "⏳ Scanning...";
            scanBtn.disabled = true;
        });
    }

    // --- 2. Result Page (result.jsp) ---
    const copyUrlBtn = document.getElementById("copyUrlBtn");
    const scannedUrlText = document.getElementById("scannedUrlText");

    if (copyUrlBtn && scannedUrlText) {
        copyUrlBtn.addEventListener("click", () => {
            navigator.clipboard.writeText(scannedUrlText.textContent.trim());
            copyUrlBtn.textContent = "Copied!";
            setTimeout(() => copyUrlBtn.textContent = "Copy", 1500);
        });
    }

    // --- 3. History Page (history.jsp) ---
    const searchInput = document.getElementById("historySearch");
    const filterBtns = document.querySelectorAll(".filter-btn");
    const tableRows = document.querySelectorAll("#historyTable tbody tr");
    let currentFilter = "ALL";

    function filterTable() {
        const query = searchInput ? searchInput.value.toLowerCase().trim() : "";
        tableRows.forEach(row => {
            const text = row.textContent.toLowerCase();
            const risk = row.getAttribute("data-risk");
            const matchesSearch = text.includes(query);
            const matchesRisk = (currentFilter === "ALL" || risk === currentFilter);
            row.style.display = (matchesSearch && matchesRisk) ? "" : "none";
        });
    }

    if (searchInput) {
        searchInput.addEventListener("input", filterTable);
    }

    filterBtns.forEach(btn => {
        btn.addEventListener("click", () => {
            filterBtns.forEach(b => b.classList.remove("active"));
            btn.classList.add("active");
            currentFilter = btn.getAttribute("data-filter");
            filterTable();
        });
    });
});