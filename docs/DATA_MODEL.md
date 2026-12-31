# データモデル

最終更新: 2026-12-31  
対象: `develop` の Fluent モデルとマイグレーション

このファイルは **今コードにあるスキーマ** の記録。次期設計の提案は [DB_DESIGN.md](./DB_DESIGN.md)。このスキーマは v1.2 で置き換わる想定。

現状はテーブル定義のみ。外部キー制約と Fluent リレーションは未設定。UUID をフィールドとして持っている。

## 関係図（意図されているつながり）

```
User.team_id ──────────────► Team.id
Team.owner_user_id ────────► User.id

OpponentSchool.my_team_id ─► Team.id
OpponentPitcher.opponent_school_id ► OpponentSchool.id
OpponentBatter.opponent_school_id  ► OpponentSchool.id

Game.opponent_school_id ───► OpponentSchool.id

PitchLog.game_id ──────────► Game.id
PitchLog.pitcher_id ───────► （参照先モデルなし）
PitchLog.batter_id ────────► （参照先モデルなし）

AIAnalysis.target_id ──────► Game.id または OpponentSchool.id（区別カラムなし）
```

自チーム選手テーブルは存在しない。

---

## users

モデル: `User.swift`  
マイグレーション: `CreateUser.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| username | String | yes | ニックネーム |
| email | String | yes | unique |
| password_hash | String | yes | 平文パスワードは保存しない想定 |
| team_id | UUID | no | 所属チーム。登録直後は空でもよい |

---

## teams

モデル: `Team.swift`  
マイグレーション: `CreateTeam.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| team_name | String | yes | |
| team_code | String | yes | unique。参加用コード |
| team_password | String | yes | 現状は平文フィールド。ハッシュ化未実装 |
| owner_user_id | UUID | yes | 作成者 |

---

## opponent_schools

モデル: `OpponentSchool.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| my_team_id | UUID | yes | この対戦校を登録した自チーム |
| school_name | String | yes | |

---

## opponent_pitchers

モデル: `OpponentPitcher.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| opponent_school_id | UUID | yes | |
| name | String | yes | |
| pitch_types | [Int] | yes | 球種コードの配列。対応表は未定義 |
| number | Int | yes | 背番号 |
| throwing_hand | Int | yes | コメント上 0=右, 1=左 |
| average_speed | Double | yes | |
| memo | String | no | |

---

## opponent_batters

モデル: `OpponentBatter.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| opponent_school_id | UUID | yes | |
| name | String | yes | |
| number | Int | yes | |
| batting_side | Int | yes | コメント上 0=右, 1=左, 2=両 |
| batting_style | Int | yes | コメント上 0=引っ張り, 1=広角, 2=流し |
| memo | String | no | |

---

## games

モデル: `Game.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| opponent_school_id | UUID | yes | |
| date | Date | yes | datetime |
| stadium | String | yes | |
| my_pitcher_name | String | yes | 自チーム先発。選手 ID ではない |

自チーム ID、スコア、勝敗、試合ステータスはない。

---

## pitch_logs

モデル: `PitchLog.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| game_id | UUID | yes | |
| pitcher_id | UUID | yes | 参照先未定義 |
| batter_id | UUID | yes | 参照先未定義 |
| inning | Int | yes | コメント上 1〜12 |
| is_bottom | Int | yes | コメント上 0=表, 1=裏 |
| ball_count | Int | yes | |
| strike_count | Int | yes | |
| out_count | Int | yes | |
| runner_status | Int | yes | エンコード方式未定義 |
| pitch_type | Int | yes | 対応表未定義 |
| course | Int | yes | コメント上 1〜16 |
| speed | Double | yes | |
| result | String | yes | 値の一覧未定義 |
| hit_direction | String | yes | 値の一覧未定義 |

---

## ai_analyses

モデル: `AIAnalysis.swift`

| カラム | 型 | 必須 | 備考 |
|--------|-----|------|------|
| id | UUID | PK | |
| target_id | UUID | yes | 試合 ID または対戦校 ID |
| advice_text | String | yes | AI の文章 |
| analysis_period | String | yes | 例: `"2026/05〜2026/06"` |
| graph_data_json | String | yes | グラフ用 JSON 文字列 |
| created_at | Date | no | 作成時自動 |

---

## マイグレーション登録順

`configure.swift`:

1. CreateTeam
2. CreateUser
3. CreateOpponentSchool
4. CreateOpponentPitcher
5. CreateOpponentBatter
6. CreateGame
7. CreatePitchLog
8. CreateAIAnalysis

外部キーがないため、この順番は現状の CREATE TABLE では必須ではない。将来 `.references` を足すなら、親テーブルを先に作る必要がある。

## モデル実装の共通点

- すべて `final class ...: Model, Content`
- `develop` では `Sendable` 指定なし
- `feature/API` では各モデルに `@unchecked Sendable` が付いている
- `@Parent` / `@Children` / `@OptionalParent` は未使用
- Content 準拠のため、DB モデルがそのまま JSON になりうる。API では DTO を分ける方針が安全（`feature/API` は UserDTO を分け始めている）

## スキーマ変更時の注意

既にローカル DB へ適用済みのマイグレーションを書き換えると、手元の DB と食い違う。適用後の変更は新しいマイグレーションを追加する。まだ誰の環境にも適用していない初期段階なら、Create 系を直す判断もありうる。適用状況が不明なときは、新しいマイグレーションを足す。
