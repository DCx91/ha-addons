ARG BUILD_FROM=ghcr.io/hassio-addons/debian-base:9.6.0
FROM ghcr.io/drumandbytes/nordvpn:1.2.18 AS nordvpn

FROM ${BUILD_FROM}

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        iproute2 \
        iptables \
        nftables \
        procps \
        libsqlite3-0 \
        libnl-3-200 \
        libnl-genl-3-200 \
        libcap-ng0 \
        libgcc-s1 \
    && groupadd --system nordvpn \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=nordvpn /usr/bin/nordvpn   /usr/bin/nordvpn
COPY --from=nordvpn /usr/sbin/nordvpnd /usr/sbin/nordvpnd
COPY --from=nordvpn /usr/lib/nordvpn/  /usr/lib/nordvpn/
COPY --from=nordvpn /var/lib/nordvpn/data/ /usr/share/nordvpn-defaults/data/

ENV LD_LIBRARY_PATH=/usr/lib/nordvpn \
    S6_VERBOSITY=0

RUN mv /usr/sbin/sysctl /usr/sbin/sysctl.real
COPY --chmod=755 sysctl-wrapper.sh /usr/sbin/sysctl

COPY rootfs /
RUN chmod a+x /etc/s6-overlay/s6-rc.d/init-nordvpn/up \
    /etc/s6-overlay/s6-rc.d/init-nordvpn/run \
    /etc/s6-overlay/s6-rc.d/nordvpn/run \
    /etc/s6-overlay/s6-rc.d/nordvpn/finish \
    /usr/local/bin/nordvpn-log-filter