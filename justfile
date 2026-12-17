# List just recipes
default:
    @just --list

# Check code-quality and validate flake evaluation
check:
    statix check . --ignore ".direnv,result,result-*"
    nix flake check

# Diff current system profile against last build generation
diff:
    @echo "--- Comparing current system with build result ---"
    nvd diff /run/current-system result/

# Format all nix files
fmt:
    nix fmt

# Inspect flake
inspect:
  nix-inspect --expr 'builtins.getFlake "{{justfile_directory()}}"'

# Update all flake inputs and test evaluation
update:
    nix flake update
    just check

# Build home-manager configuration
build:
    nh home build .

# Switch to new home-manager configuration
switch:
    nh home switch .

# Deploy home-manager configuration to remote host
deploy host:
  @activation_pkg="$(nix build --no-link --print-out-paths -b "backup" \
  ".#homeConfigurations.cycad@{{host}}.activationPackage")" && \
  nix copy --to "ssh://{{host}}" "$activation_pkg" && \
  ssh {{host}} "$activation_pkg/activate"
