output "vault_arn" {
  value = aws_backup_vault.nabil.arn
}

output "vault_name" {
  value = aws_backup_vault.nabil.name
}

output "plan_id" {
  value = aws_backup_plan.nabil.id
}

output "backup_role_arn" {
  value = aws_iam_role.backup_service_role.arn
}
