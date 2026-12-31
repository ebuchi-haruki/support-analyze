# プロジェクト概要

最終更新: 2026-12-31

## 作りたいもの

野球の試合を記録し、分析するアプリ。

アプリ内の特別な呼び方:

- 対戦チームのページ = **対戦部屋**

画面の流れは [USER_FLOW.md](./USER_FLOW.md)。

想定している使い方:

1. メール認証でログインする
2. アイコンとニックネームを登録する
3. 個人またはチームのワークスペースで対戦部屋を作る / 参加する
4. 対戦部屋で相手選手を登録し、試合の打順を入れて 1 球記録する
5. 分析結果（AI、投手、打者）を見る

未確定のプロダクト判断は [OPEN_DECISIONS.md](./OPEN_DECISIONS.md) を見る。次の DB 設計の入力は [DATA_REQUIREMENTS.md](./DATA_REQUIREMENTS.md)。

## 技術選定（確定方針）

| 項目 | 選定 |
|------|------|
| フロントエンド | Swift / SwiftUI（iOS） |
| バックエンド | Vapor |
| ORM | Fluent |
| DB エンジン | PostgreSQL |
| 認証 | 自作 JWT（ログイン手段はメール認証を希望。パスワード有無は未確定） |
| API 形式 | REST |
| AI | Gemini API |
| トークン保存（iOS） | Keychain |

補足（2026-12-31 時点の実コード）:

- iOS Deployment Target: 26.1
- Vapor: 4.x（resolved 4.121.4）
- Swift tools version: 6.0（バックエンド）
- PostgreSQL イメージ: `postgres:18-alpine`
- JWT パッケージはまだ追加されていない
- Gemini 用の HTTP クライアント実装はまだない

## 計画時のディレクトリ（ユーザー提示）

実装時の目標構成。フォルダ名は計画名であり、実リポジトリ名とは異なる。

### フロントエンド（計画名: BaseballAnalysisApp）

```
BaseballAnalysisApp/
├── App/BaseballAnalysisApp.swift
├── Preview Content/
├── Models/
│   ├── User.swift
│   ├── Match.swift
│   ├── Pitch.swift
│   └── APIResponse.swift
├── Views/
│   ├── MainTabView.swift
│   ├── Auth/ LoginView.swift, RegisterView.swift
│   ├── Input/ MatchInputView.swift, PitchLogView.swift
│   └── Analysis/ AnalysisResultView.swift
├── ViewModels/
│   ├── AuthViewModel.swift
│   ├── MatchViewModel.swift
│   └── AnalysisViewModel.swift
├── Services/
│   ├── APIClient.swift
│   ├── AuthService.swift
│   └── AIService.swift
├── Repositories/KeychainRepository.swift
├── Utilities/ Extensions/, Constants.swift
└── Resources/
```

### バックエンド（計画名: backend-vapor）

```
backend-vapor/
├── Public/
├── Resources/
├── Sources/
│   ├── App/
│   │   ├── Controllers/
│   │   ├── Migrations/
│   │   ├── Models/
│   │   ├── Services/
│   │   ├── configure.swift
│   │   └── routes.swift
│   └── Run/
├── Tests/
└── Package.swift
```

## 実際のディレクトリ（2026-12-31）

### リポジトリ全体

```
support analyze/
├── docs/
├── .github/PULL_REQUEST_TEMPLATE.md
├── .vscode/launch.json
├── support-analyze-frontend/
└── support-analyze-backend/
```

### フロントエンド実体

```
support-analyze-frontend/
├── support-analyze-frontend.xcodeproj/
└── support-analyze-frontend/
    ├── App/support_analyze_frontendApp.swift
    ├── Views/Screens/ContentView.swift
    └── Assets.xcassets/
```

計画にあった Models, ViewModels, Services, Repositories, Auth/Input/Analysis 画面は未作成。

### バックエンド実体

```
support-analyze-backend/
├── Public/.gitkeep
├── Package.swift
├── docker-compose.yml
├── Dockerfile
├── Sources/
│   ├── App/
│   │   ├── Controllers/.gitkeep
│   │   ├── Migrations/   # CreateUser など 8 個
│   │   ├── Models/       # User など 8 個
│   │   ├── Services/     # 空
│   │   ├── configure.swift
│   │   ├── routes.swift
│   │   └── entrypoint.swift
│   └── Run/main.swift    # 空。実行入口は entrypoint.swift
└── Tests/SupportAnalyzeBackendTests/
```

計画にはなかったが、`feature/API` ブランチでは `Sources/App/DTOs/` が追加されている。

## ローカル開発の想定手順

バックエンド DB:

```bash
cd support-analyze-backend
docker compose up db -d
```

接続デフォルト（`configure.swift` / `docker-compose.yml`）:

- host: localhost
- port: 5432
- user: vapor_username
- password: vapor_password
- database: vapor_database

マイグレーションと起動:

```bash
swift run App migrate
swift run App
```

サーバは通常 `http://localhost:8080`。

注意:

- コマンドは `docker compose`（`docker-compose` ではない環境がある）
- `.env` は `.gitignore` 済み。サンプルファイルはまだない
- テストは Todo 残骸のため、現状のままでは信頼できない

## Git 運用

- リモート: `origin` = GitHub `ebuchi-haruki/support-analyze`
- 統合ブランチ: `develop`
- 作業は feature ブランチ + PR
- PR 本文は `.github/PULL_REQUEST_TEMPLATE.md` に従う
- レビューは日本語、指定 prefix を付ける

## 命名の対応

| 計画 / 会話での呼び方 | 実コード |
|----------------------|----------|
| Match | バックエンド `Game` / テーブル `games` |
| Pitch | バックエンド `PitchLog` / テーブル `pitch_logs` |
| BaseballAnalysisApp | `support-analyze-frontend` |
| backend-vapor | `support-analyze-backend` |
