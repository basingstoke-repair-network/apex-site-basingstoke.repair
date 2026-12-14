# SPDX-FileCopyrightText: 2024-2026 Basingstoke Repair Network <dev@basingstoke.repair>
#
# SPDX-License-Identifier: MIT
{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: {
  # https://devenv.sh/packages/
  packages = [pkgs.git pkgs.prek];

  # Install the git hooks from .pre-commit-config.yaml (safe to re-run).
  enterShell = ''
    prek install
  '';

  languages = {
    javascript = {
      enable = true;
      package = pkgs.nodejs_22;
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
