# Values come from the nix devShell via TF_VAR_*, so `tofu apply` works with
# no flags inside the shell.

variable "resource_group_name" {
  type = string
}

variable "storage_account_name" {
  type = string
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Storage account name must be 3-24 lowercase letters/digits."
  }
}

variable "container_name" {
  type    = string
  default = "terragrunt"
}

variable "keyvault_name" {
  type = string
}

variable "location" {
  type    = string
  default = "australiaeast"
}

variable "tags" {
  type    = map(string)
  default = { department = "infra", owner = "sysadmin", purpose = "bootstrap" }
}
