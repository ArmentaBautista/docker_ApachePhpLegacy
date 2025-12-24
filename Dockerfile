FROM php:7.0.33-apache

# Habilitar mod_rewrite de Apache (común en apps legacy)
RUN a2enmod rewrite

# Copiar el código fuente al directorio web del contenedor
# Asumimos que el código estará en una carpeta 'src' localmente
COPY ./src /var/www/html/

# Exponer el puerto 80
EXPOSE 80
