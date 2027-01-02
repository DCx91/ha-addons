ARG BUILD_FROM=ghcr.io/hassio-addons/base:22.1.1
ARG VERSION="v2.39.5"
# renovate: datasource=github-releases depName=AIOStreams/engine
ARG ENGINE_VERSION="v1.4.0"

FROM ghcr.io/viren070/aiostreams:${VERSION} AS aiostreams

FROM rust:1.101.0-alpine3.24 AS engine-build
ARG ENGINE_VERSION
ENV CARGO_PROFILE_RELEASE_DEBUG=0 \
    CARGO_PROFILE_RELEASE_STRIP=true

RUN apk add --no-cache build-base git \
    && cargo install --locked --root /out \
       --git https://github.com/AIOStreams/engine \
       --tag "${ENGINE_VERSION}" engine

FROM ${BUILD_FROM} AS prune
COPY --from=aiostreams /app /app
COPY --chmod=755 prune-deps.sh /tmp/prune-deps.sh
RUN /tmp/prune-deps.sh

FROM ${BUILD_FROM}
ENV S6_VERBOSITY=0

RUN sed -i 's/=.*//' /etc/apk/world \
    && apk add --no-cache openssl nodejs jq ffmpeg

COPY --from=prune /app /app
COPY --from=aiostreams /usr/local/bin/impersonate /usr/local/bin/impersonate
COPY --from=engine-build /out/bin/aiostreams-engine /usr/local/bin/aiostreams-engine

COPY rootfs /
