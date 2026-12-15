{ inputs, ... }:
{
  # `nix fmt` uses nixfmt (RFC style), matching the formatter configured in Helix.
  flake.formatter.x86_64-linux = inputs.nixpkgs.legacyPackages.x86_64-linux.nixfmt-rs;
}
