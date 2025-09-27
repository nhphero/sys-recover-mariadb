#!/bin/bash


SCHEMA_NAME=$1
TABLE_NAME=$2
#drop database if exists
mariadb -u root -p'root' -e "DROP DATABASE IF EXISTS recover;"

# Tạo database rỗng
mariadb -u root -p'root' -e "CREATE DATABASE IF NOT EXISTS recover;"

#drop table if exists
mariadb -u root -p'root' -e "DROP TABLE IF EXISTS ${TABLE_NAME};"

echo "Tạo bảng ${TABLE_NAME} từ file ${SCHEMA_NAME}/${TABLE_NAME}.sql"
# Tạo bảng từ file ${TABLE_NAME}.sql
mariadb -u root -p'root' recover < /home/schema/${SCHEMA_NAME}/${TABLE_NAME}.sql

echo "DISCARD Table ${TABLE_NAME}"
mariadb -u root -p'root' recover -e "ALTER TABLE ${TABLE_NAME} DISCARD TABLESPACE;"
echo "move file ${SCHEMA_NAME}/${TABLE_NAME}.ibd to recover"
cp /home/backup/${SCHEMA_NAME}/${TABLE_NAME}.ibd /var/lib/mysql/recover/${TABLE_NAME}.ibd

# Thay đổi quyền sở hữu và phân quyền cho file .ibd vừa di chuyển
chmod 777 /var/lib/mysql/recover/${TABLE_NAME}.ibd


echo "IMPORT TABLESPACE cho bảng ${TABLE_NAME}"
mariadb -u root -p'root' recover -e "ALTER TABLE ${TABLE_NAME} IMPORT TABLESPACE;"

echo "Hiển thị dữ liệu đã recover từ bảng ${TABLE_NAME}:"
mariadb -u root -p'root' recover -e "SELECT * FROM ${TABLE_NAME} LIMIT 10;"


# Tạo bảng users từ file users.sql