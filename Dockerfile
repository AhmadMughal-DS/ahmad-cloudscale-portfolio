FROM nginxinc/nginx-unprivileged:stable-alpine

LABEL org.opencontainers.image.title="Muhammad Ahmad Portfolio" \
      org.opencontainers.image.description="Cloud, DevOps, and DataOps portfolio for SaaS teams"

COPY --chown=101:101 nginx.conf /etc/nginx/conf.d/default.conf
COPY --chown=101:101 index.html /usr/share/nginx/html/index.html

EXPOSE 8080
USER 101:101

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:8080/healthz || exit 1
