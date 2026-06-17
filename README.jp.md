# GCP ランディングゾーン (Terraform IaC)

オンプレミス基盤を Google Cloud へ移行するための **基盤 (ランディングゾーン)** を、
Google の **Well-Architected Framework** に沿って構築する IaC テンプレートです。

> 言語: [Tiếng Việt](README.md) | 日本語 (this file)

> フェーズ1のスコープ: **Bootstrap + Foundation**。ワークロードとハイブリッド接続は将来対応（雛形あり）。
> これは **テンプレート** です。実行前に `terraform.tfvars` に実値を入力してください。

## 構成
```
modules/        # 再利用可能な自作モジュール
  tf-state-backend, project-factory, org-policies, folder-hierarchy,
  logging-sink, iam-bindings, billing-budget, network
stages/
  00-bootstrap        # seed project + GCS state + Terraform SA
  01-foundation       # org policies, folders, logging, IAM, budget
  02-shared-services  # (雛形) 将来用 Shared VPC
environments/   # 環境別変数（ワークロード段階で使用）
docs/           # prerequisites, architecture, runbook
Makefile        # 「1コマンド」ラッパー
```

## バージョン
- Terraform: `>= 1.15`（最新 1.15.6 を想定）
- hashicorp/google プロバイダ: `>= 7.0, < 8.0`（最新 7.x）

## クイックスタート
```bash
# 0. 前提条件: docs/prerequisites.md を参照, gcloud auth application-default login

# 1. Bootstrap (初回のみ)
cd stages/00-bootstrap
cp terraform.tfvars.example terraform.tfvars   # org_id, billing_account などを入力
terraform init && terraform apply
terraform output state_bucket                  # backend.tf.gcs -> backend.tf に変更し migrate
cp backend.tf.gcs backend.tf && terraform init -migrate-state

# 2. Foundation
cd ../01-foundation
# backend.tf: bucket = <上記の state_bucket>
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform apply
```
または: `make bootstrap` の後 `make apply`。

## ドキュメント
- [docs/prerequisites.md](docs/prerequisites.md) – 前提条件と権限
- [docs/architecture.md](docs/architecture.md) – アーキテクチャと WAF マッピング
- [docs/runbook.md](docs/runbook.md) – 運用手順
- [PLAN.md](PLAN.md) – 全体計画

## 安全上の注意
- state バケットは `prevent_destroy` を有効化。
- 組織全体の org policy は既存リソースをブロックする可能性 — まず dev フォルダで検証。
- 本番環境の bootstrap/foundation で `terraform destroy` を実行しないこと。
