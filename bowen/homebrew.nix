{ ... }:

{
  homebrew = {
    enable = true;

    brews = [ ];

    casks = [
      # macOS essentials
      "scroll-reverser"
      "bitwarden"

      # coding
      "wezterm"

      # media
      "spotify"

      # social
      "whatsapp"
      "telegram"
    ];

    onActivation = {
      autoUpdate = false;
      cleanup = "zap";
    };
  };
}
