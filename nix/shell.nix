# devShells.flakeyard-workflows: the tools of the domain for people
# (FY-0017); atom-workspace joins it into devShells.default.
{ configs, warning }:
{ self, ... }:
{
  _file = ./shell.nix;

  config.perSystem =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.pre-commit.settings) hooks;
      toolConfigs = configs { inherit lib self; };
    in
    {
      devShells.flakeyard-workflows = warning lib (
        pkgs.mkShellNoCC {
          packages = [
            hooks.actionlint.package
            hooks.zizmor.package
            pkgs.shellcheck
          ];
          passthru.flakeyard.toolConfigs = toolConfigs.actionlint.paths ++ toolConfigs.zizmor.paths;
        }
      );
    };
}
