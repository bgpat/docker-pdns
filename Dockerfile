FROM alpine:3.25

RUN apk add --no-cache pdns pdns-backend-mysql pdns-doc mariadb-client python3

ADD docker-entrypoint.sh /docker-entrypoint.sh
ADD config.py /config.py

ENV API_LOGFILE= DISABLE_SYSLOG=yes GUARDIAN=yes LAUNCH=gmysql WEBSERVER_ADDRESS=0.0.0.0

CMD ["/docker-entrypoint.sh"]