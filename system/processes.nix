{ pkgs, ... }:

{
  networking.networkmanager = {
    enable = true;
    plugins = [ pkgs.networkmanager-openconnect ];
  };

  services = {
    fwupd.enable = true;
    gvfs.enable = true;
    automatic-timezoned.enable = true;
    xserver.enable = true;
    blueman.enable = true;
    ipp-usb.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;

      alsa = {
        enable = true;
        support32Bit = true;
      };
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    printing = {
      enable = true;

      drivers = with pkgs; [
        cups-filters
        cups-browsed
      ];
    };

    btrfs.autoScrub = {
      enable = true;
      fileSystems = [ "/" ];
    };

    udev.packages = with pkgs; [
      platformio-core.udev
      openocd
    ];
  };

  programs = {
    niri.enable = true;
    localsend.enable = true;
    steam.enable = true;
    gnupg.agent.enable = true;

    nix-ld = {
      enable = true;
      libraries = [ pkgs.libusb1 ];
    };

    nh = {
      enable = true;
      clean.enable = true;
    };

    git = {
      enable = true;
      config.safe.directory = "/etc/nixos";
    };

    vim = {
      enable = true;
      defaultEditor = true;
    };
  };
}
