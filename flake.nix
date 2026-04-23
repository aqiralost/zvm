{
  description = "zvm — fast, correct Zig version manager written in Zig";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    let
      perSystem = flake-utils.lib.eachDefaultSystem (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          zigPkg = pkgs.zig_0_15;
          zvmPkg = pkgs.callPackage ./nix/package.nix {
            zig_0_15 = zigPkg;
            src = self;
          };
        in
        {
          packages = {
            default = zvmPkg;
            zvm = zvmPkg;
          };

          apps = {
            default = flake-utils.lib.mkApp {
              drv = zvmPkg;
              name = "zvm";
            };
            zvm = flake-utils.lib.mkApp {
              drv = zvmPkg;
              name = "zvm";
            };
            zvm-proxy = flake-utils.lib.mkApp {
              drv = zvmPkg;
              name = "zvm-proxy";
            };
          };

          devShells.default = pkgs.mkShell {
            packages = [
              zigPkg
              pkgs.minisign
            ];
            shellHook = ''
              echo "zvm dev shell — $(${zigPkg}/bin/zig version)"
            '';
          };

          formatter = pkgs.nixfmt-rfc-style;

          checks = {
            inherit (self.packages.${system}) zvm;
          };
        }
      );
    in
    perSystem
    // {
      overlays.default = _final: prev: {
        zvm = prev.callPackage ./nix/package.nix {
          zig_0_15 = prev.zig_0_15;
        };
      };
    };
}
