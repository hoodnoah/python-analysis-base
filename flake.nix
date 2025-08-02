{
  description = "A Nix-flake-based python data analysis environment";

  inputs = {
    systems.url = "github:nix-systems/default";
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      systems,
      flake-utils,
    }:
    let
      lib = nixpkgs.lib; # Nixpkgs standard library
      eachSystem = lib.genAttrs (import systems);
    in
    {
      devShells = eachSystem (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          python = pkgs.python311.withPackages (
            ps: with ps; [
              pip
              setuptools
              wheel
            ]
          );

        in
        {
          default = pkgs.mkShell {
            # packages placed on $PATH
            packages = with pkgs; [
              # --- Python toolchain ---
              python
              dotnetCorePackages.sdk_9_0
              curl
              git
            ];
          };
        }
      );
    };
}
