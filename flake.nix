
{
  description = "Warkas POS development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
           nodejs
            bun
          # JavaScript / TypeScript LSP
          typescript-language-server
          typescript

          # Linting and formatting
          eslint
          prettier

          # Additional language servers
          vscode-langservers-extracted
        ];
      };
    };
}

