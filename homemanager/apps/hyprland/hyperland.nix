{
  config,
  pkgs,
  inputs,
  ...
}:
let
  menu = "tofi-drun --drun-launch=true";
  terminal = "alacritty";
  lock_script = pkgs.writeShellScriptBin "lock_screen" ''
    		${pkgs.brightnessctl}/bin/brightnessctl s 20% &
    		${pkgs.swaylock-effects}/bin/swaylock \
    			--screenshots \
    			--clock \
    			--indicator \
    			--indicator-radius 100 \
    			--indicator-thickness 7 \
    			--effect-blur 7x5 \
    			--effect-vignette 0.5:0.5 \
    			--ring-color bb00cc \
    			--key-hl-color 880033 \
    			--line-color 00000000 \
    			--inside-color 00000088 \
    			--separator-color 00000000 \
    			--grace 2 \
    			--fade-in 0.2
    	'';
  bluetoothToggle = pkgs.writeShellScriptBin "toggleBlue" ''
    # Get the current Bluetooth status
    sleep 5
    bluetooth_status=$(rfkill | awk '$1 == 1 && $2 == "bluetooth" {print $4}')

    if [ "$bluetooth_status" == "blocked" ]; then
        # If Bluetooth is active, turn it off
        bluetoothctl power off
        echo "Bluetooth turned OFF."
    else
        # If Bluetooth is inactive, turn it on
        bluetoothctl power on
        echo "Bluetooth turned ON."
    fi
  '';
in
{
  home.packages = with pkgs; [
    hyprland-workspaces
    xdg-desktop-portal-hyprland
  ];
  # nix.settings = {
  #   substituters = ["https://hyprland.cachix.org"];
  #   trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
  # };
  services.hyprsunset = {
    enable = true;
    settings = {
      temperature = 3000;
    };
  };
  wayland.windowManager.hyprland = {
    #    package= inputs.hyprland.packages.${pkgs.system}.hyprland;
    # package = hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    enable = true;
    configType = "lua";
    systemd.enable = true;
    systemd.variables = ["--all"];
    extraLuaFiles = {
      "vars" = {
        content = ''
          return {
            terminal = "${terminal}",
            fileManager = "${pkgs.pcmanfm}/bin/pcmanfm",
            menu = "${menu}",
            lock = "${pkgs.hyprlock}/bin/hyprlock -c ~/.config/hyprlock/hyprlock.conf",
            bluetoothToggle = "${bluetoothToggle}/bin/toggleBlue",
            wallpaper = "${./gits.jpg}",
            awww = "${pkgs.awww}/bin/awww",
          }
        '';
        autoLoad = false;
      };
      "keybinds" = {
        content = ./lua/keybinds.lua;
        autoLoad = true;
      };
      "windowrules" = {
        content = ./lua/windowrules.lua;
        autoLoad = true;
      };
      "autostart" = {
        content = ./lua/autostart.lua;
        autoLoad = true;
      };
      "look" = {
        content = ./lua/look.lua;
        autoLoad = true;
      };
    };
  };
  gtk = {
    enable = true;
    theme = {
      package = pkgs.gruvbox-dark-gtk;
      name = "gruvbox-dark";
    };
    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };
    cursorTheme = {
      package = pkgs.vanilla-dmz;
      name = "Vanilla-DMZ";
    };
  };
  home.pointerCursor = {
    package = pkgs.vanilla-dmz;
    name = "Vanilla-DMZ";
  };
}
