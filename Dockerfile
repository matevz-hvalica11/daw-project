FROM php:8.2-apache

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    libzip-dev \
    zip \
    unzip \
    openssl \
    && docker-php-ext-install mysqli pdo pdo_mysql

# Enable Apache modules
RUN a2enmod rewrite ssl headers

# Clone the GitHub repository (must be public or use SSH)
RUN git clone https://github.com/matevz-hvalica11/daw-project /var/www/daw-project

# Copy Apache configuration
COPY apache/daw-project.conf /etc/apache2/sites-available/daw-project.conf
RUN a2ensite daw-project.conf
RUN a2ensite default-ssl

# Copy SSL cert (self-signed or provided)
COPY ssl/cert.pem /etc/ssl/certs/cert.pem
COPY ssl/key.pem /etc/ssl/private/key.pem

# Set working directory
WORKDIR /var/www/daw-project/public

EXPOSE 80
EXPOSE 443
