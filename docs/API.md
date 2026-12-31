# API

最終更新: 2026-12-31

ベース URL（ローカル）: `http://localhost:8080`  
形式: REST / JSON（予定）  
認証: JWT（予定。未実装）

## develop に存在するもの

| Method | Path | 内容 |
|--------|------|------|
| GET | `/` | `"It works!"` |
| GET | `/hello` | `"Hello, world!"` |

業務 API は `develop` にはない。`routes.swift` に TodoController のコメントが残っている。

## feature/API にだけあるもの（未マージ）

| Method | Path | 内容 |
|--------|------|------|
| GET | `/` | `"Baseball Analysis API is running!"` |
| POST | `/api/users/register` | 会員登録。成功時 200 のみ |

リクエスト例:

```json
{
  "username": "haruki",
  "email": "haruki@example.com",
  "password": "plain-text-password"
}
```

処理: DTO decode → パスワードハッシュ → User 保存。  
未実装: 入力チェック、email 重複時のエラー設計、レスポンスボディ、ログイン、JWT。

## これから必要になりそうな API（未確定の草案）

実装前に [OPEN_DECISIONS.md](./OPEN_DECISIONS.md) を確認する。パスは仮。

### 認証

| Method | Path | 内容 |
|--------|------|------|
| POST | `/api/users/register` | 会員登録 |
| POST | `/api/auth/login` | ログイン。JWT を返す |
| GET | `/api/users/me` | ログイン中ユーザー |

### チーム

| Method | Path | 内容 |
|--------|------|------|
| POST | `/api/teams` | チーム作成 |
| POST | `/api/teams/join` | team_code + team_password で参加 |
| GET | `/api/teams/me` | 所属チーム |

### 対戦相手

| Method | Path | 内容 |
|--------|------|------|
| GET/POST | `/api/opponent-schools` | 対戦校一覧 / 作成 |
| GET/POST | `/api/opponent-schools/:id/pitchers` | 相手投手 |
| GET/POST | `/api/opponent-schools/:id/batters` | 相手打者 |

### 試合と投球

| Method | Path | 内容 |
|--------|------|------|
| GET/POST | `/api/games` | 試合一覧 / 作成 |
| GET | `/api/games/:id` | 試合詳細 |
| GET/POST | `/api/games/:id/pitches` | 投球ログ |

### 分析

| Method | Path | 内容 |
|--------|------|------|
| POST | `/api/analyses` | Gemini で分析を実行して保存 |
| GET | `/api/analyses/:id` | 分析結果取得 |

自チーム選手モデルを追加した場合は、その CRUD も必要になる。

## 実装時の置き場所

- ルート登録: `Sources/App/routes.swift`
- 受け口: `Sources/App/Controllers/`
- 入出力: DTO（`feature/API` では `Sources/App/DTOs/`）
- Gemini など外部通信: `Sources/App/Services/`
- DB 操作の中心は Fluent モデル

iOS 側の受け口は、計画では `Services/APIClient.swift` と機能別 Service。
