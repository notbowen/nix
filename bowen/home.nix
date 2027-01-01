{ pkgs, ... }:

{
  home.username = "bowen";
  home.homeDirectory = "/Users/bowen";

  home.packages = with pkgs; [
    # macOS essentials
    aldente
    raycast
    betterdisplay
    rectangle

    # coding
    maple-mono.NF-unhinted
    eza
    bat
    lazygit

    # social
    vesktop
  ];

  imports = [
    ./git
    ./nixvim
    ./terminal
    ./tmux
  ];

  home.stateVersion = "26.11";
}
