FROM nginx:alpine

RUN apk add --no-cache bash
RUN apk add --no-cache ca-certificates && update-ca-certificates

COPY nobotspls.conf.template /etc/nginx/templates/nobotspls.conf.template
COPY entrypoint.sh /entrypoint.sh

RUN mkdir -p /etc/nginx/conf.d

ENV LISTEN_PORT=8081
ENV AFK_BASE=https://nobotspls.com

EXPOSE 8081

ENTRYPOINT ["/bin/sh", "/entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]

