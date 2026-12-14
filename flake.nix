{
  # The upstream input (FY-0017): consumers make the atom use their copy with
  # inputs.git-hooks.follows = "git-hooks";
  # lib-atom is pinned by the atom in its own flake.lock; consumers neither
  # declare nor follow it (FY-0040).
  inputs = {
    git-hooks.url = "git+https://github.com/cachix/git-hooks.nix?ref=master&rev=98ad280009bf252197b1ea9f47830b1792c48659&shallow=1";
    lib-atom.url = "git+https://github.com/flakeyard/lib-atom?ref=v0&rev=f6f32a02f946b71c8ff6ead485957378f76a007f&shallow=1";
  };

  outputs = inputs: { flakeModules.default = import ./nix inputs; };
}
