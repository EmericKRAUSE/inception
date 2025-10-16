#!/bin/bash
set -e

MYSQL_ADMIN_PASSWORD=$(cat /run/secrets/admin_password)
MYSQL_USER_PASSWORD=$(cat /run/secrets/db_password)

cd /var/www/html

curl -O https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz --strip-components=1
rm latest.tar.gz

until mysqladmin ping -h mariadb -u root --silent; do
    sleep 2
done

if [ ! -f wp-config.php ]; then

	wp config create \
		--dbname="wordpress" \
		--dbuser="$MYSQL_USER" \
		--dbpass="$MYSQL_USER_PASSWORD" \
		--dbhost="mariadb" \
		--allow-root

	wp core install \
		--url="https://$DOMAIN_NAME" \
		--title="wordpress" \
		--admin_user="$MYSQL_ADMIN" \
		--admin_password="$MYSQL_ADMIN_PASSWORD" \
		--admin_email="ekrause@example.com" \
		--skip-email \
		--allow-root

	wp user create \
		$MYSQL_USER \
		user@example.com \
		--user_pass="$MYSQL_USER_PASSWORD" \
		--allow-root
fi

chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

if ! pgrep -x "php-fpm7.4" > /dev/null; then
	php-fpm7.4 -F
fi
