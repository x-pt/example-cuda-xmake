FROM nvidia/cuda:13.3.1-devel-ubuntu24.04 AS builder
LABEL author="X Author Name"

RUN apt-get update && \
    apt-get install -y --no-install-recommends build-essential ca-certificates curl git libreadline-dev tar unzip xz-utils && \
    rm -rf /var/lib/apt/lists/*
ARG XMAKE_VERSION=v3.1.3
RUN curl -fsSL "https://github.com/xmake-io/xmake/releases/download/${XMAKE_VERSION}/xmake-${XMAKE_VERSION}.gz.run" -o /tmp/xmake.run \
    && mkdir -p /tmp/xmake \
    && sh /tmp/xmake.run --noexec --quiet --target /tmp/xmake \
    && cd /tmp/xmake \
    && ./configure \
    && make --no-print-directory -j"$(nproc)" \
    && make --no-print-directory install PREFIX=/usr/local \
    && rm -rf /tmp/xmake /tmp/xmake.run

WORKDIR /app

COPY . .

RUN xmake --root -y

FROM nvidia/cuda:13.3.1-runtime-ubuntu24.04

LABEL author="X Author Name"

COPY --from=builder /app/build/bin/example-cuda-xmake /example-cuda-xmake

USER 65534:65534

ENTRYPOINT ["/example-cuda-xmake"]
