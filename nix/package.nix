{
  lib,
  stdenv,
  zig_0_15,
  src ? lib.cleanSourceWith {
    src = ../.;
    filter =
      path: _type:
      let
        base = baseNameOf (toString path);
      in
      !(builtins.elem base [
        "zig-out"
        ".zig-cache"
        "zig-cache"
        "result"
        ".direnv"
        ".git"
      ]);
  },
  version ? "0.1.0",
}:

stdenv.mkDerivation {
  pname = "zvm";
  inherit version src;

  nativeBuildInputs = [ zig_0_15.hook ];

  zigBuildFlags = [ "-Doptimize=ReleaseSafe" ];

  doCheck = true;

  meta = {
    description = "Fast, correct Zig version manager written in Zig";
    longDescription = ''
      Manage multiple Zig compiler versions with automatic per-project
      switching, SHA256 + minisign verification, ZLS integration, and
      shell completions.
    '';
    homepage = "https://codeberg.org/Turrain/zvm";
    license = lib.licenses.mit;
    mainProgram = "zvm";
    platforms = lib.platforms.unix;
  };
}
