resource "aws_backup_vault" "nabil" {
  name        = var.vault_name
  kms_key_arn = var.kms_key_arn
}

resource "aws_backup_vault_lock_configuration" "nabil" {
  backup_vault_name   = aws_backup_vault.nabil.name
  changeable_for_days = 3
  min_retention_days  = var.min_retention
  max_retention_days  = var.max_retention
}

resource "aws_backup_plan" "nabil" {
  name = var.plan_name

  rule {
    rule_name         = "nabil-daily-backup"
    target_vault_name = aws_backup_vault.nabil.name
    schedule          = var.backup_schedule

    lifecycle {
      delete_after = var.retention_days
    }

    copy_action {
      destination_vault_arn = var.cross_region_vault_arn
      lifecycle {
        delete_after = var.retention_days
      }
    }

    copy_action {
      destination_vault_arn = var.cross_account_vault_arn
      lifecycle {
        delete_after = var.retention_days
      }
    }
  }
}

resource "aws_backup_selection" "nabil" {
  name         = "nabil-tagged-resources"
  iam_role_arn = aws_iam_role.backup_service_role.arn
  plan_id      = aws_backup_plan.nabil.id

  selection_tag {
    type  = "STRINGEQUALS"
    key   = "ToBackup"
    value = "true"
  }

  selection_tag {
    type  = "STRINGEQUALS"
    key   = "Owner"
    value = var.owner_tag
  }
}
