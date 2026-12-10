ARG BUILD_FROM=ghcr.io/hassio-addons/base:21.1.1
ARG VERSION="v2.39.0"
FROM ghcr.io/viren070/aiostreams:${VERSION} AS aiostreams

FROM ${BUILD_FROM} AS prune
COPY --from=aiostreams /app /app
COPY --chmod=755 prune-deps.sh /tmp/prune-deps.sh
RUN /tmp/prune-deps.sh

FROM ${BUILD_FROM}
ENV S6_VERBOSITY=0
RUN sed -i 's/=.*//' /etc/apk/world \
    && apk add --no-cache openssl nodejs
COPY --from=prune /app /app

COPY rootfs /
