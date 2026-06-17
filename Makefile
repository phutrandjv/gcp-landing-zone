### Makefile wrapper cho GCP Landing Zone
### Mục tiêu: trải nghiệm "1 lệnh" cho từng tầng.
### Yêu cầu: terraform >= 1.7, gcloud đã đăng nhập ADC.

BOOTSTRAP_DIR := stages/00-bootstrap
FOUNDATION_DIR := stages/01-foundation
SHARED_DIR := stages/02-shared-services

.PHONY: help bootstrap migrate-bootstrap plan apply fmt validate clean

help:
	@echo "Targets:"
	@echo "  make bootstrap   - apply stage 00 (lần đầu, local state)"
	@echo "  make plan        - terraform plan stage 01-foundation"
	@echo "  make apply       - terraform apply stage 01-foundation"
	@echo "  make fmt         - terraform fmt toàn repo"
	@echo "  make validate    - terraform validate các stage"
	@echo "  make clean       - xóa thư mục .terraform tạm"

bootstrap:
	cd $(BOOTSTRAP_DIR) && terraform init && terraform apply
	@echo ">> Lấy state bucket: cd $(BOOTSTRAP_DIR) && terraform output state_bucket"
	@echo ">> Sau đó: cp backend.tf.gcs backend.tf (sửa <STATE_BUCKET>) && terraform init -migrate-state"

plan:
	cd $(FOUNDATION_DIR) && terraform init && terraform plan

apply:
	cd $(FOUNDATION_DIR) && terraform init && terraform apply

fmt:
	terraform fmt -recursive

validate:
	cd $(BOOTSTRAP_DIR) && terraform init -backend=false && terraform validate
	cd $(FOUNDATION_DIR) && terraform init -backend=false && terraform validate
	cd $(SHARED_DIR) && terraform init -backend=false && terraform validate

clean:
	find . -type d -name ".terraform" -prune -exec rm -rf {} \;
	find . -type f -name ".terraform.lock.hcl" -delete
