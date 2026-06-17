# Module: billing-budget

Tạo budget cho billing account với các ngưỡng cảnh báo (mặc định 50/80/100%).

Yêu cầu: SA có `roles/billing.costsManager` (hoặc `billing.admin`) trên billing account và bật API `billingbudgets.googleapis.com`.
