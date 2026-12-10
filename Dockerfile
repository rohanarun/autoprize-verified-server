FROM debian:bookworm-slim AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates build-essential git \
    && rm -rf /var/lib/apt/lists/*

ENV ELAN_HOME=/root/.elan
ENV PATH="/root/.elan/bin:${PATH}"

RUN curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | sh -s -- -y --default-toolchain leanprover/lean4:v4.36.0

WORKDIR /app
COPY lean-toolchain lakefile.lean VerifiedServerCore.lean Main.lean ./
COPY native ./native
COPY CommunityProofs ./CommunityProofs

RUN lake build

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=builder /app/.lake/build/bin/verified-server /usr/local/bin/verified-server
ENV PORT=10000
ENV WAL_PATH=/tmp/verified_server.wal
EXPOSE 10000
CMD ["/usr/local/bin/verified-server"]
