{
  description = "Home Manager configuration of tom";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # vicinae.url = "github:vicinaehq/vicinae";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    # vicinae,
    nvf,
    ...
  } @ inputs: let
    system = "aarch64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    neovimConfig = nvf.lib.neovimConfiguration {
        inherit pkgs;
        modules = [ ./modules/nvim.nix ];
    };
  in {
    packages.${system}.default = neovimConfig.neovim;
    homeConfigurations."tom" = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;

      # Specify your home configuration modules here, for example,
      # the path to your home.nix.
      modules = [
        nvf.homeManagerModules.default
        ./home.nix
        ./modules/wayland.nix
        { home.packages = [neovimConfig.neovim]; }
          # vicinae.homeManagerModules.default
      ];

      # Optionally use extraSpecialArgs
      # to pass through arguments to home.nix
      extraSpecialArgs = {
        inherit inputs;
      };
    };
  };
}
