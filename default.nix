{ pkgs ? import <nixpkgs> { } }:

pkgs.callPackage ./nix/package.nix {
  zig_0_15 = pkgs.zig_0_15;
}
