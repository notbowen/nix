{ config, ... }:

{
  home.file.".config/wezterm/wezterm.lua".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nix-darwin/bowen/terminal/wezterm.lua";

  # home.packages = with pkgs; [
  #   wezterm
  # ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history.size = 10000;

    shellAliases = {
      ls = "eza --icons=always";
      vim = "nvim";
      lg = "lazygit";
      cat = "bat";
    };
  };

  programs.starship.enable = true;
}
