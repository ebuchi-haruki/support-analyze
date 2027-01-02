# DB設計 v1.2

最終更新: 2027-01-02  
状態: 提案。確定仕様ではない。  
正本の見た目: Notion の [DB設計](https://app.notion.com/p/44757c42abd280d7a5f8d05fd3b65c4e)

対象DB: PostgreSQL 15 以上（Vapor / Fluent。開発用 Docker は 18）

v1.1 で、以前「今回は入れない」としていた 5 項目を DB 設計に追加した。  
v1.2 で、制約の矛盾、NULL を含む UNIQUE、打順履歴、二重参照を直した。  
`game_events` の `inning` と `is_bottom` は必須にした。

## 設計上の仮定

ユーザー未確定の項目は、次の仮定で進めている。確定したらこのファイルと Notion を直す。

- 分析部屋と対戦部屋は同じ。テーブル名は `rooms`
- ログインはメール + ワンタイムコード。ユーザーのパスワードは持たない
- チーム参加の「認証込み」と部屋の高セキュリティはオーナー承認
- 1ユーザーは複数チームに所属できる
- 記録チーム選手は試合ごとにも持つ。自チーム分析用にワークスペース単位の選手マスタも持つ
- 自チームマスタへの紐付けは `game_recording_players.own_player_id` だけにする
- 打順は相手・記録チームの両方を持てる。入力ではまず相手打順を必須
- 打順テーブルは履歴を残す。いま出場中の行は `is_active`
- 1球記録にはコース、球速、打球方向も残す
- 1球戻すは物理削除せず `is_cancelled`。取り消した連番は再利用しない
- 二次対戦の関係は `room_relations` だけに持つ
- 背番号は不明なら空。同じ部屋・同じ自チームマスタ内で同一番号を認める。重複時は保存し、UI で知らせる
- チームパスワードは作成時に付けるかを選べる。なしなら空
- アイコンは URL 保存

## テーブル一覧

| テーブル | 役割 |
|----------|------|
| users | メール、ニックネーム、アイコン、現在のチーム |
| email_auth_codes | メール認証コード |
| teams | チーム名・コード・パスワードハッシュ。パスワードは NULL 可 |
| team_memberships | チーム所属 |
| team_join_requests | チーム参加申請 |
| rooms | 対戦部屋。個人またはチーム所有。`room_type` で自チーム分析も表す |
| room_memberships | 部屋参加者 |
| room_join_requests | 高セキュリティの参加申請 |
| room_players | 相手選手。論理削除あり。背番号は NULL 可 |
| room_player_pitch_types | 投手の球種と系統 |
| games | 試合と得点板。同時編集用に `version` を持つ |
| game_recording_players | 記録チームの試合内選手。自チームマスタへの唯一の紐付け |
| game_lineups | DH 込みの打順履歴。交代後も旧行を残す |
| pitch_logs | 1球記録。取消は `is_cancelled` |
| game_events | 盗塁・交代・取り消しなど。得点は `runs_scored`。`inning` と `is_bottom` は必須 |
| ai_analyses | AI返答・投手分析・打者分析 |
| own_players | 自チーム選手マスタ |
| own_player_pitch_types | 自チーム投手の球種 |
| room_relations | 対戦相手の、さらに対戦相手との関連 |
| device_tokens | プッシュ通知用の端末トークン |
| notification_settings | 通知の受け取り設定 |
| notifications | 通知履歴 |
| operation_logs | 操作ログ |
| offline_drafts | オフライン下書きの同期用 |

詳細な型・制約・説明は Notion の DB設計ページにある。

## 追加した 5 項目

1. 自分のチーム分析: `rooms.room_type=own_team` と `own_players`
2. 対戦相手の対戦相手: `room_relations` のみ。`rooms.parent_room_id` は持たない
3. プッシュ通知: `device_tokens` / `notification_settings` / `notifications`
4. 操作ログ: `operation_logs`
5. オフライン下書き: 端末保存が本体。同期用に `offline_drafts`

## v1.2 の制約ルール

実装時に落とさないこと。

- `pitch_logs` の投手・打者は、相手選手 ID か試合内選手 ID のどちらか一方。自チームマスタ ID は持たない
- `game_lineups` の記録チーム側は `recording_player_id` 必須。`own_player_id` は持たない
- 自チーム集計は `game_recording_players.own_player_id` 経由
- `game_lineups` は履歴。有効行だけ `UNIQUE (game_id, side, batting_order)`。DH の守備専用投手は `batting_order` NULL、`defensive_position=P`
- `offline_drafts` は `UNIQUE NULLS NOT DISTINCT (user_id, device_id, draft_type, room_id, game_id)`
- 背番号に一意制約は付けない。同一番号は許す。重複の検知と通知は API / UI 側
- イニング得点は有効な `pitch_logs.runs_scored` と `game_events.runs_scored` を合算する
- `game_events` の `inning` と `is_bottom` は全行で必須。`runs_scored > 0` なら `scoring_side` も必須
- 試合更新は `games.version` が一致したときだけ成功させる

## 今のコードとの関係

`develop` の 8 テーブルは初期案。この設計で置き換える想定。マイグレーションを作り直すか追加するかは未決。
