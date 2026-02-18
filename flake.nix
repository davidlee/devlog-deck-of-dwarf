{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachSystem [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ] (system: let
      pkgs = nixpkgs.legacyPackages.${system};
      packageName = "zsdl3";
      # isLinux = pkgs.stdenv.isLinux;
      isDarwin = pkgs.stdenv.isDarwin;

      # Linux-specific packages
      linuxPackages = with pkgs; [
        pnpm
        vercel-pkg
      ];

      # # Linux LD_LIBRARY_PATH dependencies
      # linuxLibs = with pkgs; [
      # ];

      # Linux packages (includes zig/zls from nix)
      linuxToolchain = [
        # treesitter
        pkgs.tree-sitter
      ];

      # Linux shell: use mkShell with full toolchain
      linuxShell = pkgs.mkShell {
        name = packageName;
        packages = linuxToolchain ++ linuxPackages;
        # LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath linuxLibs;
      };

      # Darwin: nix shell breaks Zig's framework detection.
      # Just use Homebrew zig/zls directly - don't use nix develop.
      # See: doc/issues/macos_sdl.md
      darwinShell = pkgs.mkShellNoCC {
        name = packageName;
        # packages = darwinToolchain;
        shellHook = ''
        '';
      };
    in {
      formatter = pkgs.nixpkgs-fmt;

      devShells.default =
        if isDarwin
        then darwinShell
        else linuxShell;
    });
}
