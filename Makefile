.PHONY: install dev build clean deploy

# Initialize submodules (PaperMod theme)
install:
	git submodule update --init --recursive

# Run local dev server with drafts
dev:
	hugo server -F --bind 0.0.0.0

# Build for production
build:
	hugo --minify

# Clean build artifacts
clean:
	rm -rf public resources .hugo_build.lock

# Deploy is handled by GitHub Actions
deploy: build
	@echo "Push to main branch to trigger GitHub Actions deploy"
