<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, common.SpotDTO" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Results — CHILL NAVI</title>
    <%-- フォントをShippori Minchoに変更 --%>
    <link href="https://fonts.googleapis.com/css2?family=Tenor+Sans&family=Shippori+Mincho:wght@400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-color: #f7f6f2; 
            --text-color: #2c2c2c;
            --accent-color: #8c8375;
            --border-color: #d1cdc7;
            --card-bg: rgba(255, 255, 255, 0.5);
            --admin-red: #a65252;
        }
        body {
            margin: 0; font-family: 'Tenor Sans', 'Shippori Mincho', serif;
            background-color: var(--bg-color); color: var(--text-color);
            padding: 40px 20px; letter-spacing: 0.1em;
        }
        .container { max-width: 600px; margin: 0 auto; }
        header {
            margin-bottom: 60px; display: flex; justify-content: space-between; align-items: baseline;
            border-bottom: 1px solid var(--border-color); padding-bottom: 20px;
        }
        h2 { font-size: 24px; font-weight: 400; margin: 0; text-transform: uppercase; letter-spacing: 0.2em; }
        .btn-back { text-decoration: none; color: var(--accent-color); font-size: 15px; text-transform: uppercase; letter-spacing: 0.1em; }
        .spot-card {
            display: block; text-decoration: none; color: inherit;
            background: var(--card-bg); border: 1px solid var(--border-color);
            margin-bottom: 30px; padding: 25px; border-radius: 4px;
            transition: all 0.4s ease; position: relative; overflow: hidden;
        }
        .spot-card:hover {
            background: #fff; border-color: var(--text-color); transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.03);
        }
        .category-tag {
            font-size: 13px; color: var(--accent-color); text-transform: uppercase;
            letter-spacing: 0.2em; display: block; margin-bottom: 10px;
        }
        .spot-name { font-size: 20px; font-weight: 500; margin-bottom: 15px; }
        .status-area {
            display: flex; justify-content: space-between; align-items: center;
            border-top: 1px solid rgba(0,0,0,0.05); padding-top: 15px; margin-top: 15px;
        }
        .availability { font-size: 12px; font-weight: 500; }
        .availability span { font-size: 18px; margin-right: 4px; }
        .level-high { color: #a67c52; } 
        .level-low { color: var(--accent-color); }
        .no-results { text-align: center; padding: 100px 20px; color: var(--accent-color); font-size: 13px; }
        

        .floating-notice {
            position: fixed; 
            bottom: 30px; 
            left: 50%; 
            transform: translateX(-50%);
            background: var(--admin-red); 
            color: #fff; 
            padding: 16px 30px;
            font-size: 11px; 
            letter-spacing: 0.15em; 
            border-radius: 50px; 
            z-index: 1000;
            box-shadow: 0 10px 25px rgba(166, 82, 82, 0.3);
            display: flex;
            align-items: center;
            animation: slideUp 0.5s cubic-bezier(0.23, 1, 0.32, 1);
        }

        @keyframes slideUp {
            from { bottom: -60px; opacity: 0; }
            to { bottom: 30px; opacity: 1; }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h2>検索結果</h2>
            <a href="index.jsp" class="btn-back">ホームに戻る</a>
        </header>

        <%
            List<SpotDTO> list = (List<SpotDTO>) request.getAttribute("spotList");
            if (list != null && !list.isEmpty()) {
                for (SpotDTO spot : list) {
                    int total = 0;
                    try { total = Integer.parseInt(spot.getCapacity()); } catch(Exception e) { total = 0; }
                    int rem = total - spot.getCrowdLevel();
                    if(rem < 0) rem = 0;
                    String statusColor = (rem <= 3) ? "level-high" : "level-low";
        %>
            <a href="DetailServlet?id=<%= spot.getId() %>" class="spot-card">
                <span class="category-tag"><%= spot.getCategory() %> / <%= (spot.getIsOutdoor()==1 ? "屋外" : "屋内") %></span>
                <div class="spot-name"><%= spot.getName() %></div>
                <div class="status-area">
                    <div class="availability <%= statusColor %>">
                        残り<span><%= rem %></span> 席/ <%= total %> 席
                    </div>
                    <div style="font-size: 15px; color: var(--accent-color); text-transform: uppercase;">詳細 ➤</div>
                </div>
            </a>
        <%
                }
            } else {
        %>
            <div class="no-results">
                <p>条件に合うスポットがありませんでした</p>
                <a href="index.jsp" class="btn-back" style="text-decoration: underline;">条件を変更して再検索</a>
            </div>
        <% } %>
    </div>

    <% if (session.getAttribute("usingSpotId") != null) { %>
        <div class="floating-notice">
            <span style="margin-right: 10px;"></span>
            現在利用中のスポットがあります — 
            <a href="DetailServlet?id=<%= session.getAttribute("usingSpotId") %>" style="color:#fff; text-decoration:underline; margin-left:8px; font-weight: 500;">詳細を確認</a>
        </div>
    <% } %>
</body>
</html>