# API

最終更新: 2027-01-02

ベース URL（ローカル）: `http://localhost:8080`  
形式: REST / JSON（予定）  
認証: JWT（予定。未実装）

パスは仮。実装時に確定する。詳細な完了条件は GitHub issues #12 〜 #53。DB は設計 v1.2 前提。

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

この試作はパスワードあり登録。v1.2 の仮定はメール + ワンタイムコード。

## これから作る API（issue 化済み）

実装前に [OPEN_DECISIONS.md](./OPEN_DECISIONS.md) と #54 を確認する。スキーマ実装は #55。

### 認証・ユーザー

| Method | Path | issue |
|--------|------|-------|
| POST | `/api/auth/email/request` | #12 |
| POST | `/api/auth/email/verify` | #13 |
| GET | `/api/users/me` | #14 |
| PATCH | `/api/users/me` | #15 |
| PATCH | `/api/users/me/workspace` | #16 |

### チーム

| Method | Path | issue |
|--------|------|-------|
| POST | `/api/teams` | #17 |
| GET | `/api/teams` | #18 |
| POST | `/api/teams/join` | #19 |
| GET | `/api/teams/:id/join-requests` | #20 |
| POST | `/api/teams/:id/join-requests/:requestId/approve` | #21 |
| POST | `/api/teams/:id/join-requests/:requestId/reject` | #22 |

`POST /api/teams` はパスワードあり / なしを選べる。`POST /api/teams/join` は、パスワードありチームだけパスワードを検証する。

### 対戦部屋

| Method | Path | issue |
|--------|------|-------|
| GET | `/api/rooms` | #23 |
| POST | `/api/rooms` | #24 |
| GET | `/api/rooms/:id` | #25 |
| PATCH | `/api/rooms/:id` | #26 |
| POST | `/api/rooms/join` | #27 |
| GET | `/api/rooms/:id/join-requests` | #28 |
| POST | `/api/rooms/:id/join-requests/:requestId/approve` | #29 |
| POST | `/api/rooms/:id/join-requests/:requestId/reject` | #30 |

`GET /api/rooms` は `room_type` で絞る。未指定なら `opponent` だけ返す。`POST /api/rooms` は `room_type` 未指定なら `opponent`。

### 相手選手

| Method | Path | issue |
|--------|------|-------|
| GET | `/api/rooms/:id/players` | #31 |
| POST | `/api/rooms/:id/players` | #32 |
| PATCH | `/api/rooms/:id/players/:playerId` | #33 |
| DELETE | `/api/rooms/:id/players/:playerId` | #34 |
| POST | `/api/rooms/:id/players/copy` | #35 |

複製は `:id` がコピー先。ボディで `source_player_id` を渡す。同一の背番号は認める。追加・編集・複製で重複があれば保存し、UI で知らせる。API は重複の有無を返す。

### 試合と記録

| Method | Path | issue |
|--------|------|-------|
| GET | `/api/rooms/:id/games` | #36 |
| POST | `/api/rooms/:id/games` | #37 |
| GET | `/api/games/:id` | #38 |
| PATCH | `/api/games/:id` | #39 |
| PUT | `/api/games/:id/lineups` | #40 |
| POST | `/api/games/:id/recording-players` | #41 |
| GET | `/api/games/:id/pitches` | #42 |
| POST | `/api/games/:id/pitches` | #43 |
| POST | `/api/games/:id/undo` | #44 |
| POST | `/api/games/:id/events` | #45 |

試合を変える更新は `games.version` が一致したときだけ成功させる。成功したら部屋の `updated_at` を進める。

### 分析

| Method | Path | issue |
|--------|------|-------|
| GET | `/api/rooms/:id/analyses` | #46 |
| POST | `/api/rooms/:id/analyses` | #47 |
| GET | `/api/analyses/:id` | #48 |

### 後回し枠

画面優先度は後。着手前にエンドポイント単位へ分けてよい。

| 内容 | issue |
|------|-------|
| 自チーム分析の選手・部屋 | #49 |
| 対戦相手の対戦相手との関連付け | #50 |
| プッシュ通知 | #51 |
| 操作ログ | #52 |
| オフライン下書きの同期 | #53 |

## 実装時の置き場所

- ルート登録: `Sources/App/routes.swift`
- 受け口: `Sources/App/Controllers/`
- 入出力: DTO（`feature/API` では `Sources/App/DTOs/`）
- Gemini など外部通信: `Sources/App/Services/`
- DB 操作の中心は Fluent モデル

iOS 側の受け口は、計画では `Services/APIClient.swift` と機能別 Service。
