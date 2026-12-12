#!/bin/sh

mysql -h"$GMYSQL_HOST" -u"$GMYSQL_USER" -p"$GMYSQL_PASSWORD" "$GMYSQL_DBNAME" < /usr/share/doc/pdns/schema.mysql.sql
mysql -h"$GMYSQL_HOST" -u"$GMYSQL_USER" -p"$GMYSQL_PASSWORD" "$GMYSQL_DBNAME" < /usr/share/doc/pdns/enable-foreign-keys.mysql.sql
echo 'init sql query'
/config.py > /etc/pdns/pdns.conf
exec pdns_server