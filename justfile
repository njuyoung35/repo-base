default:
    @just --list

# Install declared development tools.
setup:
    mise install

# Inspect the development environment.
doctor:
    git --version
    mise --version
    just --version
    gh --version

# Run repository verification.
check:
    @echo "No project-specific checks configured."

# Show the current repository state.
status:
    git status --short --branch
