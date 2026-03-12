{ pkgs ? import <nixpkgs> {}, ... }:

let
  userSecrets = import ./userSecrets.nix;
in
  pkgs.stdenv.mkDerivation({
    name = "Jakub_Pospieszny_CV";
    src = ./.;

    buildInputs = with pkgs; [
      (texlive.combine {
        inherit (texlive)
          scheme-medium
          fontawesome
          geometry
          hyperref
          moresize
          raleway;
      })
    ];

    buildPhase = ''
      # See: https://tex.stackexchange.com/questions/496275/texlive-2019-lualatex-doesnt-compile-document
      # Without export, lualatex fails silently, with exit code '0'
      export TEXMFVAR=$(pwd)
      lualatex -interaction=nonstopmode Jakub_Pospieszny_CV.tex
    '';

    installPhase = ''
      mkdir -p $out
      cp Jakub_Pospieszny_CV.log $out
      cp Jakub_Pospieszny_CV.pdf $out
    '';
  } // userSecrets)
