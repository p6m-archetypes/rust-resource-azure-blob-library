# syntax=docker/dockerfile:1
# The same toolchain image the Rust service archetypes build in. A successful build is the proof
# that the rendered crate compiles; `cargo check` type-checks without linking a binary.
FROM rust:latest
WORKDIR /app
COPY . .
RUN cargo check --workspace
