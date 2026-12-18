# List available recipes
default:
    @just --list

# Run a local dev server
serve:
    hugo server --navigateToChanged

# Build the site into public/, as CI does
build:
    hugo --logLevel info

# Print the CV to PDF with headless Chrome, as CI does on deploy
pdf output="public/cv-maxmanders.pdf":
    mkdir -p {{ parent_directory(output) }}
    scripts/print-pdf.sh {{ quote(output) }}
