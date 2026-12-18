# List available recipes
default:
    @just --list

# Run a local dev server
serve:
    hugo server --navigateToChanged

# Build the site into public/, as CI does
build:
    hugo --logLevel info
