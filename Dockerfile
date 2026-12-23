FROM rust:1-trixie AS builder

WORKDIR /app
COPY ./src ./src
COPY ./Cargo.toml ./Cargo.lock ./

RUN cargo build --release

FROM debian:trixie-slim AS runner

WORKDIR /app
COPY --from=builder /app/target/release/jelly-stats /app/jelly-stats

# Install CA certificates so that we can do HTTPS
RUN apt-get update && apt-get install -y ca-certificates

ENTRYPOINT ["/app/jelly-stats"]
