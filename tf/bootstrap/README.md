# bootstrap

Creates the resource group, tfstate storage account + container, and Key Vault
that the Terragrunt stacks depend on. Plain OpenTofu, local state.

Inside the nix devShell (vars are pre-mapped to `TF_VAR_*`):

    az login
    cd tf/bootstrap
    tofu init && tofu apply

Already created by hand? Import first:

    sub=$(az account show --query id -o tsv)
    rg=/subscriptions/$sub/resourceGroups/$TF_VAR_resource_group_name
    tofu import azurerm_resource_group.this "$rg"
    tofu import azurerm_storage_account.tfstate "$rg/providers/Microsoft.Storage/storageAccounts/$TF_VAR_storage_account_name"
    tofu import azurerm_key_vault.this "$rg/providers/Microsoft.KeyVault/vaults/$TF_VAR_keyvault_name"

Keep `terraform.tfstate` safe (it is gitignored) — or after apply, migrate it
into the new container with a `backend "azurerm"` block and `tofu init -migrate-state`.
