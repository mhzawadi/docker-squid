FROM alpine:3.25
LABEL org.opencontainers.image.authors="matt@horwood.biz"

ENV SQUID_CONFIG_FILE=/etc/squid/squid.conf
ENV TZ=Europe/London

RUN set -x && \
  apk update && \
  apk add squid && \
  rm -f /var/cache/apk/*; \
  mkdir -p /var/cache/squid; \
  chown -R squid:squid /var/cache/squid;

VOLUME ["/var/cache/squid"]
EXPOSE 3128/tcp

CMD ["sh", "-c", "/usr/sbin/squid -f ${SQUID_CONFIG_FILE} --foreground -z && exec /usr/sbin/squid -f ${SQUID_CONFIG_FILE} --foreground -YCd 1"]
