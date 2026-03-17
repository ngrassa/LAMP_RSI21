#!/bin/bash

service mariadb start

mysql -e "CREATE DATABASE IF NOT EXISTS articlesdb;"
mysql -e "CREATE USER IF NOT EXISTS 'rsiuser'@'localhost' IDENTIFIED BY 'rsipass';"
mysql -e "GRANT ALL PRIVILEGES ON articlesdb.* TO 'rsiuser'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

mysql articlesdb < /articles.sql

apache2ctl -D FOREGROUND
