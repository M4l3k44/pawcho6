FROM scratch

ADD alpine-minirootfs-3.23.3-x86_64.tar /

ARG VERSION=1.0.0
ENV VERSION=${VERSION}

WORKDIR /app

COPY index.html .
COPY entrypoint.sh .

RUN chmod +x entrypoint.sh

FROM nginx:alpine

ARG VERSION=1.0.0
ENV VERSION=${VERSION}

COPY --from=0 /app/index.html /usr/share/nginx/html/index.html
COPY --from=0 /app/entrypoint.sh /entrypoint.sh

RUN apk add --no-cache curl && chmod +x /entrypoint.sh

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/ || exit 1

CMD ["/entrypoint.sh"]