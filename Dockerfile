FROM debian:stable-slim

LABEL version="1.0"
LABEL owner="RSI21"

# Installation Apache, MariaDB et PHP
RUN apt-get update && \
    apt-get install -y apache2 mariadb-server php php-mysql && \
    apt-get clean

# Copier les fichiers
COPY db/articles.sql /articles.sql
COPY app/ /var/www/html/
COPY start.sh /start.sh

# Supprimer la page Apache par défaut
RUN rm /var/www/html/index.html

# Donner les permissions au script
RUN chmod +x /start.sh

# Exposer le port 80
EXPOSE 80

# Lancer le script de démarrage
ENTRYPOINT ["/start.sh"]
