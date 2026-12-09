# Agent instructions

## Environment
All commands must be run inside nix develop:

```
nix develop              # Enter dev shell
nix develop --unset PATH # Enter pure dev shell
```

The dev shell provides tofu, terragrunt and az, plus the `TF_VAR_*` env vars the terragrunt backend and
`tf/bootstrap` rely on.

## Formatting
- Run `nix fmt` (treefmt, see `nix/treefmt.nix`) before committing.

## Git
- Commit and push directly to `master`. Do not create feature branches or PRs unless asked.
