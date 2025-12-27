# To learn more about how to use Nix to configure your environment
# see: https://developers.google.com/idx/guides/customize-idx-env
{ pkgs, ... }: {
  # Which nixpkgs channel to use.
  channel = "stable-24.05"; # or "unstable"

  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.clang
    pkgs.clang-tools
    pkgs.lldb
    pkgs.stdenv.cc.cc.lib
    pkgs.cmake
    pkgs.bear
    # pkgs.gcc
  ];

  # Sets environment variables in the workspace
  env = {};

  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "google.gemini-cli-vscode-ide-companion"
      "llvm-vs-code-extensions.vscode-clangd"
      "ms-vscode.cpptools"
    ];

    # Enable previews
    previews = {
      enable = true;
      previews = {};
    };

    # Workspace lifecycle hooks
    workspace = {
      # Runs when a workspace is first created
      onCreate = {
        default.openFiles = [ ".idx/dev.nix" "README.md" ];
        cmake-setup = "cmake -B build -S .";
      };
      # Runs when the workspace is (re)started
      onStart = {};
    };
  };
}
