{
  lib,
  stdenvNoCC,
  xcur2png,
  xcursorgen,
  imagemagick,
  python3,
  themeName ? "MyCustomCursor",
  version ? "1.0.0",
  xcursorSrc,
  hyprcursorSrc,
  sizes ? [
    24
    32
    48
    64
  ],
  # "Point" for pixel art, "Lanczos" or "Mitchell" for smooth art
  resizeFilter ? "Lanczos",
}:

assert lib.assertMsg (sizes != [ ]) "custom-cursor: `sizes` must not be empty";

stdenvNoCC.mkDerivation {
  pname = themeName;
  inherit version;

  dontUnpack = true;
  strictDeps = true;

  nativeBuildInputs = [
    xcur2png
    xcursorgen
    imagemagick
    python3
  ];

  # Passed as env vars so the Python script needs no Nix interpolation.
  env = {
    CURSOR_SIZES = toString sizes;
    CURSOR_FILTER = resizeFilter;
  };

  buildPhase = ''
    runHook preBuild

    mkdir -p work/out_cursors work/tmp
    cp -r --no-preserve=mode ${xcursorSrc}/cursors work/in_cursors

    python3 ${./scale-cursors.py} work/in_cursors work/out_cursors work/tmp

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    target="$out/share/icons/${themeName}"
    mkdir -p "$target"

    # Regenerated multi-size Xcursors + index.theme (renamed to match)
    cp -r work/out_cursors "$target/cursors"
    cp --no-preserve=mode ${xcursorSrc}/index.theme "$target/"
    sed -i 's/^Name=.*/Name=${themeName}/' "$target/index.theme"

    # Hyprcursor files as-is
    cp -r --no-preserve=mode ${hyprcursorSrc}/hyprcursors "$target/"
    cp --no-preserve=mode ${hyprcursorSrc}/manifest.hl "$target/"

    runHook postInstall
  '';

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    want=$(ls ${xcursorSrc}/cursors | wc -l)
    got=$(ls "$out/share/icons/${themeName}/cursors" | wc -l)
    if [ "$want" -ne "$got" ]; then
      echo "cursor count mismatch: expected $want, got $got" >&2
      exit 1
    fi

    runHook postInstallCheck
  '';

  meta = {
    description = "Multi-size Xcursor + Hyprcursor theme rebuilt from existing sources";
    platforms = lib.platforms.linux;
  };
}
