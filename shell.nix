{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  packages = [
    pkgs.zig_0_15
    pkgs.minisign
  ];

  shellHook = ''
    echo "zvm dev shell — $(zig version)"
  '';
}
