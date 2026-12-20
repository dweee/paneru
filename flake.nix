{
  description = "A sliding, tiling window manager for MacOS";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts/63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    import-tree.url = "github:vic/import-tree/eb1b52eaecc57f7c136d07ae8a93e724dfecac46";
    nixpkgs.url = "github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6";
    crane.url = "github:ipetkov/crane/d34be037e76a38deabf3b0e5605781e667f806f0";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/1396a335e0dc37fe89054a3ebb8dca21361af30d";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      { lib, self, ... }:
      {
        imports = [ (inputs.import-tree ./nix) ];
        systems = [ "aarch64-darwin" ];
        flake = {
          overlays.default = final: prev: {
            paneru = self.packages.aarch64-darwin.default;
          };
        };
        perSystem =
          { config, pkgs, ... }:

          {

            # Run `nix fmt .` to format all nix files in the repo.
            # `nixfmt-tree` allows passing a directory to format all files within it.
            formatter = pkgs.nixfmt-tree;

          };
      }
    );
}
