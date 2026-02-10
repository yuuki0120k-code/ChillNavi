# CHILL NAVI（チルナビ）

大学内の「静かに過ごせるスポット」を検索・共有するためのWebアプリケーションです。
混雑状況のリアルタイム更新機能や、詳細な設備情報（Wi-Fi、電源、飲食可否など）の確認が可能です。

## 機能一覧
- スポット検索: カテゴリや設備条件（Wi-Fi、屋外/屋内など）による絞り込み検索。
- 詳細表示: スポットごとの営業時間、収容人数、特記事項、画像の表示。
- 混雑度更新: 利用開始・終了ボタンによるリアルタイムな混雑状況のカウントアップ/ダウン。
- 管理者機能: 混雑状況をワンクリックでリセットできる管理者用モード。

## 使用技術
- Java 25 (Jakarta EE / Servlet & JSP)
- MariaDB 11.x (JDBC接続)
- Tomcat 11.x (Webコンテナ)
- Frontend: HTML5, CSS3 (Shippori Mincho Google Fonts)

## セットアップ手順

### 1. データベースの準備
MariaDBで以下のSQLを実行し、データベースとテーブルを作成してください。
（SQLファイルはリポジトリ内の `database.sql` などとして別途同封するか、以下に記載）

- `chillnavi_db` という名前でデータベースを作成。
- 40件の初期データを以下のSQLを実行してインポート。

### 2. DB接続設定の変更
`src/main/java/common/DBManager.java` を開き、自身の環境に合わせて以下の項目を書き換えてください。

```java
private static final String URL = "jdbc:mariadb://localhost:3306/chillnavi_db";
private static final String USER = "root"; // 自身のユーザー名
private static final String PASS = "〇〇"; // 自身のパスワード# ChillNavi
