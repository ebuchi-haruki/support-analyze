# Baseball Analysis App — ドキュメント

このフォルダは、野球分析アプリ（リポジトリ名: `support-analyze`）の現状・設計・未決事項をまとめた正本です。人間と AI の両方が同じ前提で作業するためのものです。

最終更新: 2027-01-02  
調査対象ブランチ: `develop`（実装の正）および未マージの `feature/API`  
ドキュメント作業ブランチ: `docs/api-review-and-decisions`

## 読む順番

1. [STATUS.md](./STATUS.md) — 今どこまで終わっていて、何が残っているか
2. [USER_FLOW.md](./USER_FLOW.md) — 画面と操作の流れ。対戦部屋などの呼び方
3. [OPEN_DECISIONS.md](./OPEN_DECISIONS.md) — 実装前に決めるべきこと
4. [DATA_REQUIREMENTS.md](./DATA_REQUIREMENTS.md) — DB 設計前に洗い出したデータ
5. [DB_DESIGN.md](./DB_DESIGN.md) — DB設計 v1.2 の要約。詳細は Notion
6. [PROJECT.md](./PROJECT.md) — 目的、技術選定、ディレクトリ
7. [DATA_MODEL.md](./DATA_MODEL.md) — 現在コードにある DB / Fluent モデル
8. [API.md](./API.md) — 実装済み / 未実装の API
9. [FOR_AI.md](./FOR_AI.md) — AI 向けの作業ルール
10. [CHANGELOG.md](./CHANGELOG.md) — このドキュメント自体の更新履歴

## プロジェクトの一文説明

野球の試合を記録し、対戦相手を分析するアプリ。個人またはチームのワークスペースで **対戦部屋** を持ち、相手選手・試合・1 球記録を残し、将来 Gemini API で分析を返す。iOS（SwiftUI）から Vapor の REST API に接続し、PostgreSQL に保存する。

## リポジトリ構成（現状）

```
support analyze/
├── docs/                          # このドキュメント
├── support-analyze-frontend/      # iOS アプリ（SwiftUI）
├── support-analyze-backend/       # Vapor API
└── .github/PULL_REQUEST_TEMPLATE.md
```

計画時の名前（`BaseballAnalysisApp/` / `backend-vapor/`）とはフォルダ名が違う。実装は現状のフォルダ名に合わせる。

## 更新ルール（必須）

コードや仕様が変わったら、必ずこの `docs/` を同じ作業の中で更新する。詳細は [FOR_AI.md](./FOR_AI.md)。
