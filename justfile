default:
    @just --list

# Prepare development dependencies
setup:
    rustup component add clippy rustfmt llvm-tools-preview
    command -v cargo-llvm-cov >/dev/null || cargo install --locked cargo-llvm-cov
    cargo fetch --locked

run *args:
    cargo run --bin toon -- {{args}}

run-ai *args:
    AGENT=1 cargo run --bin toon -- {{args}}

build:
    cargo build --release --bin toon
    mkdir -p bin
    cp target/release/toon bin/toon

fmt:
    cargo fmt

test:
    cargo test --all-targets

lint:
    cargo fmt -- --check
    cargo clippy --all-targets -- -D warnings

coverage:
    cargo llvm-cov --all-targets --fail-under-lines 90

check: lint test coverage
