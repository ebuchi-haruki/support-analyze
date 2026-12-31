---
description: 作業の前後で docs/ を読み、変更内容を docs に反映する
trigger: always_on
---

# ドキュメントを常に最新にする

作業開始時に `docs/README.md` と `docs/STATUS.md` を読む。画面仕様は `docs/USER_FLOW.md`、未決の仕様判断は `docs/OPEN_DECISIONS.md`、DB設計は `docs/DB_DESIGN.md` も読む。

コード、API、モデル、画面、ディレクトリ、方針が変わったら、同じ作業の中で `docs/` を更新する。

- 進捗: `docs/STATUS.md`
- 構成: `docs/PROJECT.md`
- データ: `docs/DATA_MODEL.md`, `docs/DB_DESIGN.md`
- API: `docs/API.md`
- 決定事項: `docs/OPEN_DECISIONS.md`（ユーザーが決めたことだけ「決定済み」へ）
- 履歴: `docs/CHANGELOG.md`

詳細は `docs/FOR_AI.md` に従う。
