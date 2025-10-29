FROM postgres:15

# Establecer variables de entorno
ENV POSTGRES_DB=sigfarma
ENV POSTGRES_USER=sigfarma_user
ENV POSTGRES_PASSWORD=sigfarma_password

# Copiar scripts de inicialización
COPY init.sql /docker-entrypoint-initdb.d/

# Exponer puerto
EXPOSE 5432