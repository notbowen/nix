{ ... }:

{
  homebrew = {
    enable = true;

    brews = [ ];

    casks = [
      # macOS essentials
      "scroll-reverser"

      # coding
      "wezterm"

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
