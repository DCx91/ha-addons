ARG VERSION="4.2.3"
FROM ghcr.io/cedya77/aiometadata:${VERSION} AS aiometadata
FROM ghcr.io/hassio-addons/base:21.1.1
ENV S6_VERBOSITY=0

RUN sed -i 's/=.*//' /etc/apk/world \
    && apk add --no-cache openssl nodejs redis

COPY --from=aiometadata /app /app
COPY rootfs /
