{
  description = "Monitors and changes the keyboard layout on Hyprland";

  inputs = {
    nixpkgs.url      = "github:NixOS/nixpkgs/nixos-25.11";
    flake-utils.url  = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.callPackage ./default.nix { };

        devShells.default = pkgs.mkShell {
          packages = [ pkgs.python3 pkgs.hyprland ];
        };
      }
    ) // {
      overlays.default = final: prev: {
        hyprland-keyboard-changer = final.callPackage ./default.nix { };
      };
    };
}
