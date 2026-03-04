module "nabil_backup" {
  source = "./modules/aws-backups"

  vault_name               = "nabil-prod-vault"
  plan_name                = "nabil-standard-plan"
  retention_days           = 90
  owner_tag                = "owner@eulerhermes.com.com"
  cross_region_vault_arn   = "arn:aws:backup:eu-west-1:123456789012:vault:nabil-ireland-vault"
  cross_account_vault_arn  = "arn:aws:backup:eu-central-1:999999999999:vault:nabil-backup-account-vault"
}
