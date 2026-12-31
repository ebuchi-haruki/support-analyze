# ドキュメント更新履歴

## 2026-12-31

- `docs/` を新設
- リポジトリ全体（`develop` と未マージ `feature/API`）を調査し、進捗・データモデル・API・未決事項を記載
- AI 向けの読み方と更新ルールを `docs/FOR_AI.md` に記載
- ユーザーフローを `docs/USER_FLOW.md` に記載。対戦部屋という呼び方を反映
- DB 設計前の不足データを `docs/DATA_REQUIREMENTS.md` に整理
- 決定済みフローと、DB 設計前の未決事項を `docs/OPEN_DECISIONS.md` に反映
- Notion の空だった DB設計ページに、野球分析アプリのテーブル設計 v1 を記載
- `docs/DB_DESIGN.md` を追加
- DB設計に、自チーム分析・二次対戦分析・プッシュ通知・操作ログ・オフライン下書きを追加（v1.1）
- DB設計 v1.2: 自チーム選手参照の一元化、下書き UNIQUE の NULL 対応、打順履歴、二次対戦関係の一本化、背番号 NULL 可、イベント得点、1球の論理取消、チームパスワード NULL 可、試合の楽観ロックを反映
- DB設計 v1.2: `game_events.inning` と `is_bottom` を必須にし、イニング別得点の合算から NULL 行が落ちないようにした
- Antigravity 用のルール `.agents/rules/keep-docs-updated.md` を追加
