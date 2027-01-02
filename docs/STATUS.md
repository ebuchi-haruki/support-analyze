# 進捗ステータス

最終更新: 2027-01-02  
基準ブランチ: `develop`（HEAD: `762dfcf` Merge PR #11 add-docs）  
ドキュメント作業ブランチ: `docs/api-review-and-decisions`

## 全体の位置づけ

土台づくりの途中。ディレクトリ、DB テーブル定義、Docker/PostgreSQL 接続までは進んでいる。アプリとして動く機能（認証の完成、CRUD API、試合入力、分析、JWT、Gemini）はまだない。

ざっくりの完成度:

| 領域 | 状態 |
|------|------|
| リポジトリ整理 / ディレクトリの箱 | ほぼ完了 |
| DB スキーマ（モデル + マイグレーション） | テーブル作成まで完了。制約・正規化は未完 |
| バックエンド API | `develop` では未着手。`feature/API` に会員登録の試作あり |
| 認証 JWT | 未着手 |
| iOS 画面 | ログイン風の仮 UI のみ |
| AI 分析 | 保存用テーブルのみ |
| テスト | Vapor テンプレートの Todo テストが残っており、現状のコードと不一致 |
| 本番デプロイ | 未着手 |

---

## 終わっていること

### 共通

- フロントとバックを 1 リポジトリにまとめ済み
- GitHub: `https://github.com/ebuchi-haruki/support-analyze`
- デフォルト作業ブランチは `develop`
- PR テンプレートあり（日本語、レビュー prefix 付き）

### バックエンド（`support-analyze-backend`）

- Vapor 4 + Fluent + PostgreSQL のプロジェクト作成
- `Package.swift` に vapor / fluent / fluent-postgres-driver / swift-nio
- `docker-compose.yml` で PostgreSQL 18 を起動できる構成
- `Dockerfile`（Vapor テンプレート由来）
- `configure.swift` で PostgreSQL 接続とマイグレーション登録
- Fluent モデル 8 個:
  - `User`, `Team`, `OpponentSchool`, `OpponentPitcher`, `OpponentBatter`, `Game`, `PitchLog`, `AIAnalysis`
- 対応する Create マイグレーション 8 個。`configure.swift` に登録済み
- `Sources/App/Controllers/` フォルダ（`.gitkeep` のみ）
- `Sources/App/Services/` フォルダ（空）
- 起動確認用ルート: `GET /` → `"It works!"`、`GET /hello` → `"Hello, world!"`
- エントリポイントは `Sources/App/entrypoint.swift`（`Sources/Run/main.swift` は空）

### フロントエンド（`support-analyze-frontend`）

- Xcode プロジェクト作成（Bundle ID: `com.haruki.support-analyze-frontend`）
- iOS Deployment Target 26.1、iPhone / iPad
- SwiftUI の起動: `support_analyze_frontendApp` → `ContentView`
- `ContentView` に野球アイコンと LOGIN 表示の仮画面
- Assets（AppIcon / AccentColor）

### 開発環境メモ

- マシン上で `docker` と `docker compose` は利用可能（確認時点: Docker 29.4.0 / Compose v5.1.1）
- 過去ターミナルでは `docker-compose`（ハイフン付き）が command not found。使うコマンドは `docker compose`

---

## 終わっていないこと

### バックエンド

- JWT ライブラリ未導入（`vapor/jwt` などが `Package.swift` にない）
- パスワードハッシュ以外の認証一式（ログイン、トークン発行、ミドルウェア）
- コントローラ / DTO / Service の本実装（`develop` 上）
- 各リソースの REST API（Team, Game, PitchLog, Opponent*, AIAnalysis）
- Gemini API 連携
- 環境変数の `.env.example`
- 外部キー制約、ユニーク制約の見直し（email と team_code 以外ほぼなし）
- モデル間の Fluent リレーション（`@Parent` / `@Children` 未使用。UUID を直接持っている）
- テストの作り直し
- `Package.swift` のテストターゲット名 `AppTests` と実フォルダ `Tests/SupportAnalyzeBackendTests`、および `@testable import SupportAnalyzeBackend` の不一致
- テンプレート残骸の掃除（`routes.swift` の TodoController コメント、空の `main.swift` など）

### フロントエンド

計画ディレクトリのうち、実在するのは起動ファイル、仮の `ContentView`、Assets のみ。

未作成:

- `Models/`（User, Match, Pitch, APIResponse など）
- `Views/` の本画面（Login / Register / MainTab / MatchInput / PitchLog / Analysis）
- `ViewModels/`
- `Services/`（APIClient, AuthService, AIService）
- `Repositories/KeychainRepository`
- `Utilities/`, Preview Content
- 画面遷移、タブ、入力フォーム、グラフ表示
- バックエンドとの通信

### プロダクトとして

- 会員登録〜ログイン〜チーム参加の一連の流れ
- 対戦校・選手の登録
- 試合作成と 1 球ごとの記録
- 記録データの閲覧
- AI 分析の実行と結果表示
- オフライン時の入力（必要なら）

---

## ブランチと未マージ作業

| ブランチ | 内容 | `develop` へのマージ |
|----------|------|----------------------|
| `develop` | 現状の正。モデル・マイグレーションまで | — |
| `feature/table-setting` | テーブル設定。PR #9 でマージ済み | 済 |
| `feature/API` | `UserController` + `UserDTO` + `POST /api/users/register`。モデルに `@unchecked Sendable`。誤って空ファイル（`=`, `reading` など）が混入 | **未マージ** |
| `8-featurelogin-page` / `feture/login-page` | ログイン画面用。`develop` との差分コミットなし | — |
| `main` | 初期の Todo テンプレートと旧フロント名 | 古い |

`feature/API` の会員登録試作:

- エンドポイント: `POST /api/users/register`
- 受け取り: `{ username, email, password }`
- `req.password.hash` でハッシュ化して `User` を保存
- 成功時は `HTTPStatus.ok` のみ（ユーザー情報も JWT も返さない）
- バリデーション、重複メールの扱い、ログイン API はなし

`git stash` が 2 件ある。中身は UI 状態ファイルなど軽微なもので、機能実装ではない。

---

## 既知の不具合・注意

1. テストコードが Todo 前提のままなので、`swift test` は現状失敗する可能性が高い。
2. `Game` に自チーム ID がない。試合がどのチームのものか、対戦校経由でしか辿れない。
3. 自チームの選手モデルがない。`PitchLog.pitcher_id` / `batter_id` が誰を指すかコード上で未定義。
4. `AIAnalysis.target_id` が試合 ID か対戦校 ID かを区別するカラムがない。
5. `Team.team_password` が平文想定の文字列。ハッシュ化されていない。
6. `User.team_id` と `Team.owner_user_id` が循環しうる。作成順を決めないと登録処理が書けない。
7. マイグレーションに `.references(...)` がなく、DB レベルの外部キーがない。

---

## 次にやるべきこと（推奨順）

ユーザーフローは [USER_FLOW.md](./USER_FLOW.md) まで具体化した。DB設計 v1.2 の提案は [DB_DESIGN.md](./DB_DESIGN.md) と Notion の DB設計ページにある。自チーム分析、二次対戦、通知、操作ログ、オフライン下書きもテーブルに含めた。v1.2 で選手参照、打順履歴、下書きの UNIQUE、得点集計の制約を直した。試合イベントのイニングと表裏も必須にした。

1. 残っている v1.2 の仮定をユーザーが確認する（#54）。チームパスワードの選択式と、同一背番号の許可は決定済み
2. 既存マイグレーションとの差分方針を決める（作り直すか、追加マイグレーションか）
3. v1.2 のモデルとマイグレーションを実装する（#55）
4. その後に認証、部屋、試合記録、分析の実装へ進む（#12 〜 #53）

---

## ファイル一覧（実装ソースのみ）

### バックエンド

```
support-analyze-backend/
├── Package.swift
├── docker-compose.yml
├── Dockerfile
├── README.md                 # Vapor テンプレートの説明のみ
├── Sources/App/
│   ├── configure.swift
│   ├── entrypoint.swift
│   ├── routes.swift
│   ├── Controllers/.gitkeep
│   ├── Services/             # 空
│   ├── Models/*.swift        # 8 モデル
│   └── Migrations/*.swift    # 8 マイグレーション
├── Sources/Run/main.swift    # 空
└── Tests/.../SupportAnalyzeBackendTests.swift
```

### フロントエンド

```
support-analyze-frontend/
├── support-analyze-frontend.xcodeproj/
└── support-analyze-frontend/
    ├── App/support_analyze_frontendApp.swift
    ├── Views/Screens/ContentView.swift
    └── Assets.xcassets/
```
