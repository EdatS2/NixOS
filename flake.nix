{
  description = "flake for ishikawa";
  inputs = {
    nixpkgs = {
      url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz";
    };
    himmelblau.url = "github:himmelblau-idm/himmelblau/main";
    himmelblau.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    # hyprland.url = "github:hyprwm/Hyprland";
    # old_pkgs.url = "github:nixos/nixpkgs/nixos-23.11";
    # nixos-06cb-009a-fingerprint-sensor = {
    # url = "github:ahbnr/nixos-06cb-009a-fingerprint-sensor";
    # inputs.nixpkgs.follows = "old_pkgs";
    # };
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-vfio.url = "github:j-brn/nixos-vfio";
    nixos-vfio.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      himmelblau,
      #    , hyprland
      #    , nixos-06cb-009a-fingerprint-sensor
      #    , old_pkgs
      lanzaboote,
      nixos-vfio,
      nix-index-database,
    }:
    {
      nixosConfigurations = {
        ishikawa = nixpkgs.lib.nixosSystem rec {
          specialArgs = inputs;
          modules = [
            ./laptop/configuration.nix
            ./smb/smb.nix
            nix-index-database.nixosModules.nix-index
            home-manager.nixosModules.home-manager
            {
              home-manager.extraSpecialArgs = nixpkgs.lib.mkMerge [
                specialArgs
              ];
              home-manager.users.kusanagi = import ./homemanager/kusanagi.nix;
            }
          ];
        };
        borma = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./lenovo/configuration.nix
            ./smb/smb.nix
            home-manager.nixosModules.home-manager
            lanzaboote.nixosModules.lanzaboote
            nix-index-database.nixosModules.nix-index
            # nixos-06cb-009a-fingerprint-sensor.nixosModules.open-fprintd
            # nixos-06cb-009a-fingerprint-sensor.nixosModules.python-validity
            {
              home-manager.extraSpecialArgs = nixpkgs.lib.mkMerge [
                inputs
              ];
              home-manager.users.kusanagi = import ./homemanager/kusanagi.nix;
            }
          ];
        };
        saito = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./werk/configuration.nix
            home-manager.nixosModules.home-manager
            lanzaboote.nixosModules.lanzaboote
            nix-index-database.nixosModules.nix-index
            himmelblau.nixosModules.himmelblau
            {
              home-manager.extraSpecialArgs = nixpkgs.lib.mkMerge [
                inputs
              ];
              home-manager.users.kusanagi = import ./homemanager/kusanagi.nix;
            }
          ];
        };
      };
    };
}
