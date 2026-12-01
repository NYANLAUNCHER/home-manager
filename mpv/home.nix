{ config, pkgs, lib, ... }:
{
  home.file = {
    ".config/mpv/" = {
      source = ./.;
      recursive = true;
      force = true;
    };
  };

  programs.mpv = {
    enable = true;
    scripts = (with pkgs; [
      mpvScripts.mpris
    ]);
  };

  home.packages = (with pkgs; [
    mpv yt-dlp
    playerctl
  ]);
}
