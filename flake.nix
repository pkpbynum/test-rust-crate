{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      rec {
        packages.default = pkgs.callPackage ./package.nix { };
        devShells.default = pkgs.mkShell {
          inputsFrom = [ packages.default ];
        };
        formatter = pkgs.nixfmt-tree.override {
          settings = {
            # additional treefmt config
          };
          runtimeInputs = [
            # additional formatter packages
          ];
        };
      }
    );
}
