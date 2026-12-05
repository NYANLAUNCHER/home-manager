{ config, pkgs, lib, username, homeDirectory, system, inputs, ... }:
{
  home = {inherit username homeDirectory;};

  # Environment Variables:
  home.sessionVariables = {};

  # Config Files:
  # NOTE: Manage plain text through "filename".text = ''contents''
  home.file = {
    # Directories:
    ".config/git/".source =      ./git;
    ".config/ghostty/".source =  ./ghostty;
    ".config/aerc/".source =     ./aerc;
    ".config/newsboat/".source = ./newsboat;
    ".config/zathura/".source =  ./zathura;
    ".config/moxide/".source =   ./moxide; # markdown-oxide, see: https://oxide.md/Configuration
    ".config/vivify".source =    ./vivify;
    ".config/yazi/" = {
      source = ./yazi;
      recursive = true;
      force = true;
    };
    ".config/zellij/" = {
      source = ./zellij;
      recursive = true;
      force = true;
    };
    ".config/qutebrowser/" = {
      source = ./qutebrowser;
      recursive = true;
      force = true;
    };
    ".config/nix/" = {
      source = ./nix;
      recursive = true;
      force = true;
    };
    # Files:
    ".config/mimeapps/".source = ./mimeapps.list;
    ".profile".source = ./.profile;
    ".inputrc".source = ./.inputrc;
    ".bashrc".source =  ./.bashrc;
    # Unused:
    #".config/luakit/".source = ./luakit;
  };

  # Packages:
  fonts.fontconfig.enable = true;
  home.packages = (with pkgs; [
    # Development
    ghostty
    zellij
    just
    git lazygit gh
    aerc # email client
    newsboat # rss/atom feed reader
    devenv

    # Utils
    btop
    tree
    file
    xclip
    ripgrep-all
    multitail # like GNU `tail` but for multiple files
    libqalculate # advanced calculator
    jq

    # Graphical
    qutebrowser
    luakit
    nsxiv
    f3d
    vivify # live md viewer, see: https://github.com/jannis-baum/Vivify

    # Fonts
    nerd-fonts.jetbrains-mono
  ]);
  programs.gpg.homedir = "${config.xdg.dataHome}/gnupg";
  programs.zathura.enable = true;
  programs.yazi = {
    enable = true;
    package = inputs.yazi.packages.${system}.default;
    enableBashIntegration = true;
    enableZshIntegration = true;
  };

  dconf = {
    enable = true;
    settings."org/gnome/shell" = {
      enabled-extensions = [
        pkgs.gnomeExtensions.appindicator.extensionUuid
      ];
    };
  };

  xdg.enable = true;
  xdg.systemDirs.data = [
    "${config.home.profileDirectory}/share"
  ];
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    projects    = "$HOME/src";
    download    = "$HOME/tmp";
    documents   = "$HOME/files";
    music       = "$HOME/media/audio/music";
    pictures    = "$HOME/media/imgs";
    videos      = "$HOME/media/vids";
    desktop     = "$HOME/.desktop";
    templates   = "$HOME/.attic/templates";
    publicShare = "$HOME/.attic/public";
  };
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "application/pdf" = [ "zathura.desktop" ];
      "inode/directory" = [ "yazi.desktop" ];
      "text/plain" = [ "helix.desktop" ];
      "video/mp4" = [ "mpv.desktop" ];
      "audio/mpeg" = [ "mpv.desktop" ];
      "x-scheme-handler/http" = [ "qutebrowser.desktop" ];
      "x-scheme-handler/https" = [ "qutebrowser.desktop" ];
    };
  };

  # Home-manager Configs:
  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
