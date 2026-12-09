remote_state {
  backend = "azurerm"

  config = {
    resource_group_name  = "${get_env("TF_VAR_resource_group_name")}"
    storage_account_name = "${get_env("TF_VAR_storage_account_name")}"
    container_name       = "${get_env("TF_VAR_container_name")}"
    key                  = "${path_relative_to_include()}/terraform.tfstate"
  }
}

generate "backend" {
  path      = "backend.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  backend "azurerm" {
    resource_group_name  = "${get_env("TF_VAR_resource_group_name")}"
    storage_account_name = "${get_env("TF_VAR_storage_account_name")}"
    container_name       = "${get_env("TF_VAR_container_name")}"
    key                  = "${path_relative_to_include()}/terraform.tfstate"
  }
  required_providers {
    azapi = {
      source = "Azure/azapi"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}
EOF
}

generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "azurerm" {
  features {}
}
provider "azapi" {
}
provider "cloudflare" {
}
EOF
}
