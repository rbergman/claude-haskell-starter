.PHONY: setup build test run clean help

# Default target
help:
	@echo "Haskell Starter - Available targets:"
	@echo ""
	@echo "  make setup    Install hpack and hspec-discover"
	@echo "  make build    Generate cabal file and build"
	@echo "  make test     Run all tests"
	@echo "  make run      Run the application"
	@echo "  make clean    Remove build artifacts"
	@echo ""

# One-time setup: install required tools
setup:
	cabal install hpack hspec-discover --ignore-project
	@echo "Setup complete. Run 'make build' to compile."

# Generate cabal file and build
build:
	hpack
	cabal build

# Run tests
test:
	hpack
	cabal test --test-show-details=direct

# Run the application
run:
	cabal run haskell-starter

# Clean build artifacts
clean:
	cabal clean
	rm -f haskell-starter.cabal
