{
  description = "1Hung1's nixos config";

  outputs =
    args@{ self, ... }:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      import-tree = import ./lib/import-tree.nix;
    in
    inputs.flake-parts.lib.mkFlake { inputs = args // inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        (import-tree [
          ./modules
          ./hosts
        ])
      ];
    };
}
