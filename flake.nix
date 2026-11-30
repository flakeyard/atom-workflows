{
  # The upstream input (FY-0017): consumers make the atom use their copy with
  # inputs.git-hooks.follows = "git-hooks";
  # lib-atom is pinned by the atom in its own flake.lock; consumers neither
  # declare nor follow it (FY-0040).
  inputs = {
    git-hooks.url = "git+https://github.com/cachix/git-hooks.nix?ref=master&rev=26f3f17f0d64137a569aa30ad953a59ab6662be2&shallow=1";
    lib-atom.url = "git+https://github.com/flakeyard/lib-atom?ref=v0&rev=99d4af06332a1a4b33f51aa4d2ccf2b3627af46b&shallow=1";
  };

  outputs = inputs: { flakeModules.default = import ./nix inputs; };
}
