{ pkgs, ... }:

let
  pyinit = pkgs.writeShellApplication {
    name = "pyinit";
    runtimeInputs = [ pkgs.direnv ];
    text = ''
      # create <file>: writes stdin into <file>, but never overwrites an existing one
      create() {
        if [ -e "$1" ]; then
          echo "skipped $1 (already exists)"
          cat > /dev/null
        else
          cat > "$1"
          echo "created $1"
        fi
      }

      create shell.nix <<'EOF'
      { pkgs ? import <nixpkgs> {} }:

      pkgs.mkShell {
        packages = [
          pkgs.python3
          pkgs.uv
        ];

        shellHook = '''
          if [ ! -d .venv ]; then
            python -m venv .venv
          fi
          source .venv/bin/activate
        ''';
      }
      EOF

      create .envrc <<'EOF'
      use nix
      EOF

      create requirements.txt < /dev/null

      create .gitignore <<'EOF'
      .venv/
      .direnv/
      __pycache__/
      EOF

      direnv allow .

      echo
      echo "Success: project set up and direnv allowed."
      echo "Next: add your modules to requirements.txt, then run:"
      echo "  pip install -r requirements.txt"
    '';
  };
in
{
  # nix-direnv is needed for 'use nix' in .envrc to work
  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;

  environment.systemPackages = [ pyinit ];
}
