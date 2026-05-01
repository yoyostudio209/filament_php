FROM php:8.4-alpine
LABEL maintainer="dlsimple@gmail.com"
LABEL Description="uustudio.cc - Filament PHP runtime"
LABEL version=2.0

COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/
COPY --from=composer /usr/bin/composer /usr/local/bin/

RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.cloud.tencent.com/g' /etc/apk/repositories && \
    apk update && \
    apk upgrade && \
    apk add --no-cache supervisor nodejs && \
    rm -rf /var/cache/apk/* && \
    install-php-extensions intl zip pdo_mysql pcntl gd bcmath opcache redis swoole

COPY conf/octane-supervisord.ini /etc/supervisor.d/octane-supervisord.ini
COPY conf/php-uustudio.ini /usr/local/etc/php/conf.d/php-uustudio.ini

WORKDIR /var/www/html/
EXPOSE 8000

CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisord.conf"]
