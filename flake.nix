{
  description = "oxip - Colorful (and oxidized) network interface information on macOS and Linux";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    fenix.url = "github:nix-community/fenix";
  };

  outputs =
    {
      self,
      nixpkgs,
      fenix,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (system: {
        default =
          let
            pkgs = nixpkgs.legacyPackages.${system};
            toolchain = fenix.packages.${system}.stable.toolchain;
          in
          pkgs.mkShell {
            packages = [
              pkgs.stylua
              # Added Rust to build blink.cmp native fuzzy library
              toolchain
              pkgs.rust-analyzer
            ];
          };
      });
    };
}
