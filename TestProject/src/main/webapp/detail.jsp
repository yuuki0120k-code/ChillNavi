<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="common.SpotDTO" %>
<% 
    SpotDTO spot = (SpotDTO) request.getAttribute("spot"); 
    if (spot == null) { response.sendRedirect("index.jsp"); return; }
    
    int currentUsage = spot.getCrowdLevel();
    int totalCap = 0;
    try { totalCap = Integer.parseInt(spot.getCapacity()); } catch(Exception e) { totalCap = 0; }
    int remaining = Math.max(0, totalCap - currentUsage);
    

    Integer usingSpotId = (Integer) session.getAttribute("usingSpotId");
    

    boolean isUsingAny = (usingSpotId != null); 
    boolean isUsingThis = isUsingAny && usingSpotId.equals(spot.getId()); 
%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= spot.getName() %> — CHILL NAVI</title>
    <link href="https://fonts.googleapis.com/css2?family=Tenor+Sans&family=Shippori+Mincho:wght@400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-color: #f7f6f2; --text-color: #3a3a38; --accent-color: #8c8375;
            --border-color: #d1cdc7; --card-bg: rgba(255, 255, 255, 0.5); --admin-red: #a65252;
        }
        

        body { 
            margin: 0; 
            font-family: 'Tenor Sans', 'Shippori Mincho', serif; 
            background-color: var(--bg-color); 
            color: var(--text-color); 
            padding: 60px 20px; 
            letter-spacing: 0.1em;
        }
        
        .main-content { max-width: 600px; margin: 0 auto; }

        .spot-image-container { width: 100%; height: 350px; margin-bottom: 40px; overflow: hidden; border-radius: 4px; border: 1px solid var(--border-color); }
        .spot-image-container img { width: 100%; height: 100%; object-fit: cover; }

        h1 { font-size: 28px; font-weight: 400; margin-bottom: 40px; letter-spacing: 0.2em; text-transform: uppercase; text-align: center; }

        .status-header { text-align: center; margin-bottom: 50px; border: 1px solid var(--text-color); padding: 40px 20px; background: #fff; }
        .avail-label { font-size: 15px; color: var(--accent-color); letter-spacing: 0.3em; margin-bottom: 10px; display: block; }
        .avail-number { font-size: 56px; display: block; margin: 15px 0; font-family: 'Tenor Sans', sans-serif; }
        .avail-total { font-size: 14px; color: var(--accent-color); }

        .action-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-top: 30px; }
        .btn { padding: 18px; font-size: 15px; text-transform: uppercase; letter-spacing: 0.2em; cursor: pointer; border-radius: 50px; font-family: inherit; transition: 0.4s; }
        

        .btn-start { background: var(--text-color); color: #fff; border: 1px solid var(--text-color); }
        .btn-start:disabled { 
            background: transparent; color: var(--border-color); border-color: var(--border-color); 
            cursor: not-allowed; opacity: 0.6; 
        }
        

        .btn-end { background: transparent; border: 1px solid var(--border-color); color: var(--text-color); }
        .btn-end:disabled { opacity: 0.2; cursor: not-allowed; }

        .info-section { margin-bottom: 40px; }
        .section-title { font-size: 14px; color: var(--accent-color); text-transform: uppercase; letter-spacing: 0.2em; margin-bottom: 15px; display: block; font-weight: bold; }

        .combined-card { background: var(--card-bg); border: 1px solid var(--border-color); border-radius: 4px; overflow: hidden; }
        
        .card-amenity-label { padding: 20px 20px 10px; font-size: 14px; color: var(--accent-color); letter-spacing: 0.2em; font-weight: 500; }
        .card-upper { padding: 0 20px 25px; background: rgba(255, 255, 255, 0.3); border-bottom: 1px solid var(--border-color); }
        .facility-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .facility-item { font-size: 13px; display: flex; align-items: center; }
        .dot { width: 8px; height: 8px; border-radius: 50%; margin-right: 15px; border: 1px solid var(--border-color); }
        .dot.active { background: var(--accent-color); border-color: var(--accent-color); }

        .card-lower { padding: 10px 20px; }
        .detail-row { display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid rgba(0,0,0,0.05); font-size: 14px; }
        .detail-row:last-child { border-bottom: none; }
        .info-label { color: var(--accent-color); font-size: 14px; text-transform: uppercase; }

        .note-box { font-size: 13px; color: #555; line-height: 1.8; padding: 20px; border-left: 2px solid var(--accent-color); background: rgba(140, 131, 117, 0.05); margin-top: 20px; }

        footer { text-align: center; margin-top: 60px; display: flex; flex-direction: column; gap: 20px; align-items: center; }
        .btn-list-back { 
            text-decoration: none; background: var(--accent-color); color: #fff; 
            padding: 12px 30px; border-radius: 50px; font-size: 15px; 
            text-transform: uppercase; letter-spacing: 0.2em; transition: 0.3s;
        }
        .btn-list-back:hover { opacity: 0.8; }
        .link-home { text-decoration: none; color: var(--accent-color); font-size: 14px; text-transform: uppercase; border-bottom: 1px solid var(--border-color); }

        .admin-box { margin-bottom: 30px; padding: 20px; border: 1px dashed var(--admin-red); border-radius: 8px; width: 100%; box-sizing: border-box; }
        .btn-reset { background: var(--admin-red); border: none; color: #fff; padding: 10px 20px; border-radius: 20px; font-size: 10px; cursor: pointer; font-family: inherit; }
    </style>
</head>
<body>
    <div class="main-content">
        <div class="spot-image-container">
            <img src="images/<%= spot.getId() %>.jpg" onerror="this.src='images/default.jpg';">
        </div>

        <h1><%= spot.getName() %></h1>

        <div class="status-header">
            <span class="avail-label">現在の利用可能座席数</span>
            <span class="avail-number"><%= remaining %></span>
            <span class="avail-total">全 <%= totalCap %> 席中</span>
            
            <div class="action-grid">
                <form action="CrowdUpdateServlet" method="post" style="display:contents;">
                    <input type="hidden" name="id" value="<%= spot.getId() %>">
                    <input type="hidden" name="change" value="1">
                    <%-- 判定: 何かを利用中(isUsingAny)、または満席(remaining <= 0)ならボタン無効 --%>
                    <button type="submit" class="btn btn-start" <%= (isUsingAny || remaining <= 0) ? "disabled" : "" %>>
                        <%= isUsingAny ? (isUsingThis ? "利用中" : "他を利用中") : "利用スタート" %>
                    </button>
                </form>
                
                <form action="CrowdUpdateServlet" method="post" style="display:contents;">
                    <input type="hidden" name="id" value="<%= spot.getId() %>">
                    <input type="hidden" name="change" value="-1">
                    <%-- 判定: このスポットを利用中(isUsingThis)でなければボタン無効 --%>
                    <button type="submit" class="btn btn-end" <%= (!isUsingThis) ? "disabled" : "" %>>
                        利用終了
                    </button>
                </form>
            </div>
            
            <%-- 利用中の場合、さりげなくアナウンスを表示 --%>
            <% if (isUsingAny && !isUsingThis) { %>
                <p style="font-size: 10px; color: var(--admin-red); margin-top: 15px;">※現在別のスポットを利用中です。終了してから次をご利用ください。</p>
            <% } %>
        </div>

        <div class="info-section">
            <span class="section-title">この場所の情報</span>
            <div class="combined-card">
                <div class="card-amenity-label">設備</div>
                <div class="card-upper">
                    <div class="facility-grid">
                        <div class="facility-item"><span class="dot <%= spot.getHasWifi()==1 ? "active" : "" %>"></span> Wi-Fi</div>
                        <div class="facility-item"><span class="dot <%= spot.getHasSocket()==1 ? "active" : "" %>"></span> 電源</div>
                        <div class="facility-item"><span class="dot <%= spot.getFoodAllowed()==1 ? "active" : "" %>"></span> 飲食可</div>
                        <div class="facility-item"><span class="dot <%= spot.getHasTable()==1 ? "active" : "" %>"></span> テーブル</div>
                    </div>
                </div>
                <div class="card-lower">
                    <div class="detail-row"><span class="info-label">利用可能時間</span><span><%= spot.getOpeningHours() %></span></div>
                    <div class="detail-row"><span class="info-label">カテゴリー</span><span><%= spot.getCategory() %></span></div>
                    <div class="detail-row">
                        <span class="info-label">自動販売機の近さ</span>
                        <span><%= (spot.getVendingMachineDist()==1 ? "近い" : "遠い") %></span>
                    </div>
                </div>
            </div>
            
            <div class="note-box">
                <%= (spot.getNotes() != null && !spot.getNotes().isEmpty()) ? spot.getNotes() : "特記事項はございません" %>
            </div>
        </div>

        <footer>
            <% if ("true".equals(request.getParameter("admin"))) { %>
                <div class="admin-box">
                    <span style="font-size:10px; color:var(--admin-red); display:block; margin-bottom:10px;">ADMINISTRATOR MODE</span>
                    <form action="CrowdUpdateServlet" method="post">
                        <input type="hidden" name="id" value="<%= spot.getId() %>">
                        <input type="hidden" name="action" value="reset">
                        <button type="submit" class="btn-reset">RESET ALL SEATS</button>
                    </form>
                </div>
            <% } %>

            <a href="SearchServlet?category=全て" class="btn-list-back">検索結果画面に戻る</a>
            <a href="index.jsp" class="link-home">ホームに戻る</a>
        </footer>
    </div>
</body>
</html>