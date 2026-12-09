{ ... }:
{
  perSystem =
    { pkgs, kayeLib, ... }:
    let
      inherit (kayeLib.pythonTools) pythonEnv;
      my_azure-cli =
        with pkgs.azure-cli;
        withExtensions [
          extensions.account
          extensions.reservation
        ];
    in
    {
      devShells.default = pkgs.mkShell {
        packages = with pkgs; [
          cowsay
          opentofu
          terragrunt
          my_azure-cli
        ];
        shellHook = ''
          export ROOT_DIR=$(${pkgs.git}/bin/git rev-parse --show-toplevel)
          ${pkgs.cowsay}/bin/cowsay "Working on project root directory: $ROOT_DIR"
          cd "$ROOT_DIR"
          export CLOUDFLARE_API_TOKEN=$(az keyvault secret show \
            --vault-name "$TF_VAR_keyvault_name" \
            --name "CLOUDFLARE-API-TOKEN" \
            --query value -o tsv 2>/dev/null)
        '';
        # shared by terragrunt (root.hcl backend) and tf/bootstrap
        TF_VAR_resource_group_name = "rg-kayeralleta-ae";
        TF_VAR_storage_account_name = "kayeralleta";
        TF_VAR_container_name = "terragrunt";
        TF_VAR_keyvault_name = "kv-kayeralleta-ae";
      };
    };
}
