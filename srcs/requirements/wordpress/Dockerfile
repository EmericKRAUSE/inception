FROM	debian:bullseye

RUN	apt-get update && apt-get install -y \
	php-fpm \
	php-mysql \
	wget \
	tar \
	curl \
	less \
	unzip \
	mariadb-client \
	&& apt-get clean && rm -rf /var/lib/apt/lists/*

RUN	wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar -O /usr/local/bin/wp \
	&& chmod +x /usr/local/bin/wp

RUN mkdir -p /run/php && \
    sed -i 's/listen = \/run\/php\/php7.4-fpm.sock/listen = 9000/' /etc/php/7.4/fpm/pool.d/www.conf && \
    sed -i 's/;listen.mode = 0660/listen.mode = 0660/' /etc/php/7.4/fpm/pool.d/www.conf && \
    sed -i 's/;daemonize = yes/daemonize = no/' /etc/php/7.4/fpm/php-fpm.conf

RUN mkdir -p /var/www/html && \
    chown -R www-data:www-data /var/www/html

WORKDIR	/var/www/html

COPY	./tools/init_wp.sh /init_wp.sh

RUN	chmod +x /init_wp.sh

ENTRYPOINT	["/init_wp.sh"]
