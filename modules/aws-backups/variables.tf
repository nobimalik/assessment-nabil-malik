variable "vault_name" {
  type = string
}

variable "plan_name" {
  type = string
}

variable "kms_key_arn" {
  type        = string
  default     = null
  description = "KMS key for backup encryption"
}

variable "backup_schedule" {
  type    = string
  default = "cron(0 5 * * ? *)"
}

variable "retention_days" {
  type = number
}

variable "min_retention" {
  type    = number
  default = 7
}

variable "max_retention" {
  type    = number
  default = 365
}

variable "cross_region_vault_arn" {
  type        = string
  description = "Destination vault ARN for cross-region copy (e.g. Ireland)"
}

variable "cross_account_vault_arn" {
  type        = string
  description = "Destination vault ARN for cross-account copy (Backup account)"
}

variable "owner_tag" {
  type = string
}
