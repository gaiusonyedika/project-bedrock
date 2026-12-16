resource "aws_budgets_budget" "this" {
  count = var.use_emulator ? 0 : 1

  name         = "bedrock-budget"
  budget_type  = "COST"
  limit_amount = "20"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = ["gaiusonyedika86@gmail.com"]
  }

  cost_filter {
    name   = "TagKeyValue"
    values = ["Project$barakat-2026-capstone"]
  }
}