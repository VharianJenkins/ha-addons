ARG BUILD_FROM
FROM $BUILD_FROM

ARG BUILD_ARCH
ARG FRP_VERSION

# frpc (Tunnel-Client) aus dem offiziellen Release, Prüfsumme wird kontrolliert.
# nginx korrigiert die Absender-Kopfzeilen, bevor sie Home Assistant erreichen.
RUN set -eux; \
    apk add --no-cache nginx; \
    case "${BUILD_ARCH}" in \
      aarch64) arch=arm64 ;; \
      amd64) arch=amd64 ;; \
      *) echo "Architektur nicht unterstützt: ${BUILD_ARCH}"; exit 1 ;; \
    esac; \
    name="frp_${FRP_VERSION}_linux_${arch}"; \
    base="https://github.com/fatedier/frp/releases/download/v${FRP_VERSION}"; \
    cd /tmp; \
    curl -fsSLo "${name}.tar.gz" "${base}/${name}.tar.gz"; \
    curl -fsSLo sums.txt "${base}/frp_sha256_checksums.txt"; \
    grep " ${name}.tar.gz\$" sums.txt | sha256sum -c -; \
    tar -xzf "${name}.tar.gz"; \
    install -m 755 "${name}/frpc" /usr/bin/frpc; \
    rm -rf /tmp/frp_* /tmp/sums.txt

COPY nginx.conf /etc/nginx/nginx.conf
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD ["/run.sh"]
