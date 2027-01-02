{ ... }: {
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = "nix-command flakes";

  users.users.bowen = {
    name = "bowen";
    home = "/Users/bowen";
  };

  networking = {
    hostName = "macdonels"; # shell prompt
    computerName = "macdonels"; # finder / settings
    localHostName = "macdonels"; # Bonjour name (macdonels.local)
  };

  system.defaults = {
    dock = {
      tilesize = 44;

      show-recents = false;
      minimize-to-application = true;
      mru-spaces = false;

      persistent-others = [ ];
      persistent-apps = [
        { app = "/System/Applications/System Settings.app"; }
        { app = "/Applications/Safari.app"; }
        { app = "/Applications/WezTerm.app"; }
        { app = "/System/Applications/Calendar.app"; }
        { app = "/Users/bowen/Applications/Home Manager Apps/Obsidian.app"; }
        { app = "/Applications/WhatsApp.app"; }
        { app = "/Applications/Telegram.app"; }
        { app = "/Users/bowen/Applications/Home Manager Apps/Vesktop.app"; }
      ];
    };

    finder = {
      FXPreferredViewStyle = "Nlsv";
      AppleShowAllExtensions = true;
      ShowPathbar = true;
      ShowStatusBar = true;
    };

    trackpad = {
      Clicking = true;
      Dragging = true;
      DragLock = true;
    };

    menuExtraClock.Show24Hour = true;

    loginwindow.GuestEnabled = false;

    screencapture.target = "clipboard";

    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleScrollerPagingBehavior = true;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
    };

    CustomUserPreferences.NSGlobalDomain."com.apple.mouse.linear" = true;
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  system.primaryUser = "bowen";
  system.stateVersion = 6;
}
