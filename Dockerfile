FROM rust:1.85-slim AS builder
ARG ANKI_VERSION=25.09.2

ENV TARGET=x86_64-unknown-linux-musl
RUN rustup target add "$TARGET"

RUN apt-get update && \
	apt-get install -y --no-install-recommends \
	musl-dev=1.2.3-1 protobuf-compiler && \
	ln -s /usr/bin/x86_64-linux-musl-gcc /usr/bin/musl-gcc
RUN cargo install --locked --target "$TARGET" --git https://github.com/ankitects/anki.git --tag $ANKI_VERSION anki-sync-server

FROM scratch
LABEL description="Anki sync server"
LABEL maintainer="Michael Gutbier <dev@michael-gutbier.de>"

COPY --from=builder /usr/local/cargo/bin/anki-sync-server /anki-sync-server
CMD ["/anki-sync-server"]
