#!/bin/sh
IP=$(hostname -i)
HNAME=$(hostname)

sed -i "s/SERVER_IP/${IP}/g" /usr/share/nginx/html/index.html
sed -i "s/SERVER_HOSTNAME/${HNAME}/g" /usr/share/nginx/html/index.html
sed -i "s/APP_VERSION/${VERSION}/g" /usr/share/nginx/html/index.html

nginx -g "daemon off;"