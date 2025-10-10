# Streetview Memories

Google ストリートビューの過去の写真をInstagram風に投稿・共有できるWebアプリケーションです。

## 機能

- Google Mapsで場所を選択してストリートビュー画像を取得
- 年月を指定して過去の風景を記録
- Instagram風のグリッドレイアウトで一覧表示
- レスポンシブデザイン対応

## 技術スタック

- Ruby 3.4.3
- Rails 8.0.2
- PostgreSQL
- Tailwind CSS
- Google Maps JavaScript API
- Google Street View Static API

## セットアップ

### 1. リポジトリのクローン

```bash
git clone <repository-url>
cd streetview_memories
```

### 2. 依存関係のインストール

```bash
bundle install
```

### 3. データベースのセットアップ

```bash
bin/rails db:create
bin/rails db:migrate
```

### 4. Google Maps APIキーの取得と設定

1. [Google Cloud Console](https://console.cloud.google.com/) にアクセス
2. 新しいプロジェクトを作成
3. 以下のAPIを有効化：
   - Maps JavaScript API
   - Street View Static API
4. APIキーを作成
5. `.env` ファイルにAPIキーを設定：

```bash
GOOGLE_MAPS_API_KEY=your_api_key_here
```

### 5. サーバーの起動

```bash
bin/rails server
```

ブラウザで http://localhost:3000 にアクセス

## 使い方

1. 「New memory」ボタンをクリック
2. 地図上で場所をクリックして選択
3. タイトル、年月、説明などを入力
4. 「Create Memory」で保存

## Renderへのデプロイ

### 必要な設定

1. Renderでアカウントを作成
2. 新しいWeb Serviceを作成
3. リポジトリを接続
4. 環境変数を設定：
   - `GOOGLE_MAPS_API_KEY`: Google Maps APIキー
   - `DATABASE_URL`: 自動設定（PostgreSQLサービスをリンク）

### デプロイコマンド

Renderは自動的に以下を実行します：
- `bundle install`
- `bin/rails db:migrate`
- `bin/rails assets:precompile`

## ライセンス

MIT License
