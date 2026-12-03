{ pkgs }:

let
  unwrapped = pkgs.fastfetch-unwrapped.overrideAttrs (oldAttrs: {
    buildInputs = oldAttrs.buildInputs ++ [ pkgs.directx-headers ];
    cmakeFlags = oldAttrs.cmakeFlags ++ [
      (pkgs.lib.cmakeBool "ENABLE_DIRECTX_HEADERS" true)
    ];
    # Upstream shell completions hard-code the build-time python interpreter,
    # which drags its whole closure (clang included, ~1.3 GiB) into this
    # package's runtime closure.
    postInstall = (oldAttrs.postInstall or "") + ''
      rm -rf $out/share/bash-completion $out/share/fish $out/share/zsh
    '';
  });
in
pkgs.fastfetch.override {
  fastfetch-unwrapped = unwrapped;
  # nixpkgs puts apple-sdk_15 + moltenvk on LD_LIBRARY_PATH on darwin; the
  # binary links no store dylibs, so keep only what the image module needs.
  runtimeDependencies =
    if pkgs.stdenv.hostPlatform.isDarwin then
      [
        pkgs.chafa
        pkgs.imagemagick
        pkgs.sqlite
      ]
    else
      null;
  extraRuntimeDependencies = [ pkgs.directx-headers ];
}
