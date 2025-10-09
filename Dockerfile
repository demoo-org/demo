FROM phpdockerio/php:8.2-fpm

WORKDIR "/app"

RUN apt-get update \
    && apt-get -y --no-install-recommends install \
        php8.2-imagick \
        php8.2-xdebug \
        php8.2-gd \
        php8.2-mysql \
        php8.2-sqlite3 \
        sqlite3 \
        libsqlite3-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/doc/*

# Copia todos os arquivos do repositório para dentro da imagem
COPY . /app

# Comando que inicia o servidor embutido do PHP
CMD ["php", "-S", "0.0.0.0:80", "-t", "/app"]
