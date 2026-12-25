with import <nixpkgs> {};

let
  # External Script: This reads './dev.tmux' and puts it into a binary named 'dev-tmux'
  tmuxLayout   = pkgs.writeShellScriptBin "dev-tmux" (builtins.readFile ./dev.tmux);
in
pkgs.mkShell {

  name = "tmux-dev";
  nativeBuildInputs = with pkgs; [
    go

    oh-my-zsh
    tmux
    tmuxLayout
    tree
  ];

  LANGUAGE = "Tmux";
  VERSION  = "tmux -V";

  shellHook = ''
    # Optional: Script environment start up
    echo "Welcome to $LANGUAGE Development Environment"
    $VERSION

    # Create Writable TMP
    GO_TMP="$HOME/.cache/nix-go-tmp"
    export TMPDIR="$GO_TMP"
    export GOTMPDIR="$GO_TMP"
    export TEMP="$GO_TMP"
    export TEMPDIR="$GO_TMP"
    export TMP="$GO_TMP"
    export NIX_BUILD_TOP="$GO_TMP"

    # Only create if directory does not exist
    mkdir -p "$GO_TMP"

    # The Trap: This kills the tmux session as soon as you exit the nix-shell
    # It ensures no "ghost" sessions stay running in the background.
    trap "tmux kill-session -t go-dev" EXIT

    # Perform Tmux Dev Layout
    exec dev-tmux
  '';
}
