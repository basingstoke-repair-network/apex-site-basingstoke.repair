# SPDX-FileCopyrightText: 2024-2026 Basingstoke Repair Network <dev@basingstoke.repair>
#
# SPDX-License-Identifier: MIT
{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: let
  # Use the Node.js from the nixpkgs revision pinned in flake.lock, so the
  # dev shell runs exactly the Node.js version the flake's `site` package
  # is built with.
  flakeNixpkgs = import (builtins.fetchTree (builtins.fromJSON (builtins.readFile ./flake.lock)).nodes.nixpkgs.locked) {
    inherit (pkgs.stdenv.hostPlatform) system;
  };
in {
  # https://devenv.sh/packages/
  packages = [pkgs.git pkgs.prek];

  # Install the git hooks from .pre-commit-config.yaml (safe to re-run).
  enterShell = ''
    prek install
  '';

  languages = {
    javascript = {
      enable = true;
      package = flakeNixpkgs.nodejs_22;
      npm = {
        enable = true;
        install.enable = true;
      };
    };
    nix.enable = true;
    typescript.enable = true;
  };

  devcontainer.enable = true;
  difftastic.enable = true;
}
