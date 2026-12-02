# Tool configuration paths exposed for atom-workspace (FY-0044):
# devShells.flakeyard-workflows.passthru.flakeyard.toolConfigs lists the
# standard paths of actionlint and zizmor, and workspace.forbidToolConfigs
# passes on a clean project and fails on a project with those files.
{
  facts,
  fixture,
  inputs,
  ...
}:
{
  perSystem =
    { pkgs, system, ... }:
    let
      withWorkspace =
        name:
        fixture {
          inherit name;
          module = {
            imports = [ inputs.atom-workspace.flakeModules.default ];
            workspace.forbidToolConfigs = true;
          };
        };
      clean = withWorkspace "good";
      forbidden = withWorkspace "project-config";
      cleanCheck = clean.checks.${system}.workspace-tool-configs;
      failure = pkgs.testers.testBuildFailure forbidden.checks.${system}.workspace-tool-configs;
      assertions = facts pkgs "test-tool-configs-facts" {
        "toolConfigs lists actionlint and zizmor paths" =
          clean.devShells.${system}.flakeyard-workflows.passthru.flakeyard.toolConfigs == [
            ".github/actionlint.yaml"
            ".github/actionlint.yml"
            ".github/zizmor.yml"
            ".github/zizmor.yaml"
            "zizmor.yml"
            "zizmor.yaml"
          ];
      };
    in
    {
      checks.test-tool-configs = pkgs.runCommand "test-tool-configs" { } ''
        test -e ${assertions}
        test -e ${cleanCheck}
        log=${failure}/testBuildFailure.log
        cat "$log"
        test "$(grep -cF '  - .github/actionlint.yaml' "$log")" -eq 1
        test "$(grep -cF '  - .github/zizmor.yml' "$log")" -eq 1
        touch $out
      '';
    };
}
