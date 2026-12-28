{...}:
{
  homebrew = {
    enable = true;

    taps = [
      "homebrew/services"
    ];

    brews = [
      "gh"
      "n"
      "defaultbrowser"
      "mas"
      "mtools"
      "sesh"
      "nmap"
      "libyaml" # Ruby
      "gmp" # Ruby
      "pkg-config" # Ruby
      "mongosh"
      "ollama"
      "whisper-cpp"
      "python@3.12"
      "sox"
      "herdr"
      "cocoapods" # Expo: expo run:ios
      "openjdk@21" # Maestro (iOS simulator UI tests)
    ];

    casks = [
      "font-fira-code-nerd-font"
      "google-drive"
      "1password"
      "beeper"
      "ghostty"
      "scroll-reverser"
      "gpg-suite"
      "imageoptim"
      "anki"
      "claude"
      "claude-code@latest"
      "docker"
      "logi-options+"
      "google-chrome"
      "protonvpn"
      "nextcloud"
      "mactex"
      "mongodb-compass"
      "spotify"
      "affinity-photo"
      "affinity-designer"
      "affinity-publisher"
      "steam"
      "android-studio"
    ];

    # Mac App Store Apps
    #
    # Disabled: `nix-rebuild` runs `sudo darwin-rebuild`, so `brew bundle`
    # executes as root. `mas install` can't authenticate as root (App Store /
    # StoreKit sessions are tied to the logged-in GUI user), so every entry
    # here fails on activation. These apps are already installed and update
    # themselves via the App Store; install them manually with `mas install`
    # as your user if needed. Kept as documentation.
    #
    # masApps = {
    #   "todoist" = 585829637;
    #   "kindle" = 302584613;
    #   "paprika" = 1303222628;
    #   "klack" = 6446206067;
    #   "toothfairy" = 1191449274;
    #   "final-cut-pro" = 424389933;
    #   "logic-pro" = 634148309;
    #   "tailscale" = 1475387142;
    #   "amphetamine" = 937984704;
    #   "xcode" = 497799835;
    # };
    onActivation = {
      upgrade = true;
      autoUpdate = true;
      cleanup = "zap"; 
    };
  };
}
