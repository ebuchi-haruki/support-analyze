# AI 向け作業ルール

このリポジトリで作業する AI は、実装の前に `docs/` を読み、作業の後に `docs/` を更新する。

最終更新: 2026-12-31

## 最初に読むファイル

1. `docs/README.md`
2. `docs/STATUS.md`
3. `docs/USER_FLOW.md`
4. `docs/OPEN_DECISIONS.md`
5. 作業内容に応じて `DB_DESIGN.md` / `DATA_REQUIREMENTS.md` / `PROJECT.md` / `DATA_MODEL.md` / `API.md`

コードとドキュメントが食い違う場合は、コードを正としてドキュメントを直す。未決事項を AI が独断で確定仕様にしない。提案はしてよいが、`OPEN_DECISIONS.md` の「決定済み」に書くのはユーザーが決めたあと。

## 作業後に必ず更新するもの

変更内容に応じて、次を同じ作業内で更新する。

| 変わったもの | 更新するファイル |
|--------------|------------------|
| 機能の完了 / 未完了 | `docs/STATUS.md` |
| 画面、API、モデル、ディレクトリ | `docs/PROJECT.md`, `docs/DATA_MODEL.md`, `docs/API.md` |
| ユーザーフロー | `docs/USER_FLOW.md` |
| DB 設計前のデータ要件 | `docs/DATA_REQUIREMENTS.md` |
| DB設計 v1.2 | `docs/DB_DESIGN.md` と Notion の DB設計ページ |
| ユーザーが方針を決めた | `docs/OPEN_DECISIONS.md` |
| 上記のいずれか | `docs/CHANGELOG.md` に日付付きで追記 |
| 読み方やルール | `docs/README.md`, `docs/FOR_AI.md` |

更新したら、各ファイル先頭付近の「最終更新」日付をその日の日付にする。

## 実装上の前提

- フロントは `support-analyze-frontend` の SwiftUI
- バックは `support-analyze-backend` の Vapor
- DB は PostgreSQL + Fluent
- 認証は自作 JWT（未実装。新規導入時はパッケージ追加が必要）
- AI は Gemini（サーバー側で呼ぶ想定。API キーをアプリに埋め込まない）
- 会話と PR、ドキュメントは日本語でよい
- フォルダ名を計画名（`BaseballAnalysisApp` / `backend-vapor`）に勝手にリネームしない

## やってはいけないこと

- `docs/` を読まずに、計画ディレクトリだけを見てファイルを大量作成する
- `develop` に無い `feature/API` のコードを、マージ済みであるかのように扱わない。参照するときは未マージと書く
- 秘密情報（DB パスワードの本番値、JWT 秘密鍵、Gemini API キー）をドキュメントや Git に書かない
- ユーザーが頼んでいないコミットや PR を作らない

## 現状の短い要約

野球の分析アプリ。対戦チームのページは対戦部屋と呼ぶ。ユーザーフローは `docs/USER_FLOW.md`。DB設計の提案は `docs/DB_DESIGN.md`。既存コードの DB は初期案。API・認証・本画面・AI はこれから。詳細は `docs/STATUS.md`。
