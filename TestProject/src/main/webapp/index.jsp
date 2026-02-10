<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CHILL NAVI — University Spot</title>
    <%-- フォントをShippori Minchoに変更 --%>
    <link href="https://fonts.googleapis.com/css2?family=Tenor+Sans&family=Shippori+Mincho:wght@400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-color: #f7f6f2; 
            --text-color: #2c2c2c;
            --accent-color: #8c8375;
            --border-color: #d1cdc7;
            --input-bg: rgba(255, 255, 255, 0.4);
        }

        body {
            margin: 0; font-family: 'Tenor Sans', 'Shippori Mincho', serif;
            background-color: var(--bg-color); color: var(--text-color);
            min-height: 100vh; display: flex; align-items: center; justify-content: center;
            letter-spacing: 0.1em;
        }

        .wrapper { width: 100%; max-width: 500px; padding: 60px 25px; }
        header { margin-bottom: 60px; text-align: center; }
        h1 { font-size: 40px; font-weight: 400; letter-spacing: 0.2em; text-transform: uppercase; margin: 0; }
        .subtitle { font-size: 13px; color: var(--accent-color); margin-top: 12px; letter-spacing: 0.3em; }

        .form-section { margin-bottom: 40px; }
        .section-label { font-size: 15px; color: var(--accent-color); margin-bottom: 12px; display: block; text-transform: uppercase; font-weight: 500; }

        .select-container { position: relative; width: 100%; }
        select {
            width: 100%; padding: 15px;
            background: var(--input-bg); border: 1px solid var(--border-color);
            border-radius: 4px;
            font-family: 'Tenor Sans', 'Shippori Mincho', serif;
            font-size: 14px; color: var(--text-color);
            appearance: none; cursor: pointer; transition: all 0.3s;
            text-transform: uppercase; letter-spacing: 0.1em;
        }
        select option {
            font-family: 'Tenor Sans', 'Shippori Mincho', serif;
            background: var(--bg-color);
            color: var(--text-color);
        }
        select:focus { outline: none; border-color: var(--text-color); background: #fff; }
        
        .select-container::after {
            content: ''; position: absolute; right: 20px; top: 50%;
            width: 8px; height: 8px;
            border-right: 1px solid var(--accent-color); border-bottom: 1px solid var(--accent-color);
            transform: translateY(-70%) rotate(45deg); pointer-events: none;
        }

        .checkbox-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .checkbox-item {
            font-size: 12px; display: flex; align-items: center; text-transform: uppercase;
            cursor: pointer; background: var(--input-bg);
            border: 1px solid var(--border-color); padding: 15px;
            border-radius: 4px; transition: 0.3s;
        }
        .checkbox-item:has(input:checked) { border-color: var(--text-color); background: #fff; }
        .checkbox-item input { margin-right: 12px; accent-color: var(--accent-color); }

        .btn-container { text-align: center; margin-top: 60px; }
        .btn-search {
            background: var(--text-color); border: 1px solid var(--text-color);
            color: #fff; padding: 18px 80px; font-size: 15px;
            letter-spacing: 0.3em; cursor: pointer; transition: all 0.4s ease;
            text-transform: uppercase; border-radius: 50px; font-family: 'Tenor Sans', sans-serif;
        }
        .btn-search:hover { background: transparent; color: var(--text-color); }
    </style>
</head>
<body>
    <div class="wrapper">
        <header>
            <h1>Chill Navi</h1>
            <div class="subtitle">Finding serenity on campus</div>
        </header>

        <form action="SearchServlet" method="get">
            <div class="form-section">
                <span class="section-label">カテゴリーを選択</span>
                <div class="select-container">
                    <select name="category">
                        <option value="全て">スポットを選択</option>
                        <option value="ベンチ">ベンチ</option>
                        <option value="ラウンジ">ラウンジ</option>
                        <option value="教室">教室</option>
                        <option value="カフェテリア">カフェテリア</option>
                    </select>
                </div>
            </div>

            <div class="form-section">
                <span class="section-label">設備</span>
                <div class="checkbox-grid">
                    <label class="checkbox-item"><input type="checkbox" name="hasWifi" value="1"> Wi-Fi</label>
                    <label class="checkbox-item"><input type="checkbox" name="hasSocket" value="1"> 電源</label>
                    <label class="checkbox-item"><input type="checkbox" name="foodAllowed" value="1"> 飲食可</label>
                    <label class="checkbox-item"><input type="checkbox" name="hasTable" value="1"> テーブル</label>
                </div>
            </div>

            <div class="btn-container">
                <button type="submit" class="btn-search">検索</button>
            </div>
        </form>
    </div>
</body>
</html>