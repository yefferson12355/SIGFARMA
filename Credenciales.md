Email: admin@sigfarma.com

Password: admin

PostgREST API (http://localhost:3000)
Qué es: Convierte automáticamente tu base de datos PostgreSQL en una API REST

Para qué sirve:

Acceder a tus tablas via HTTP (GET, POST, PUT, DELETE)

No necesitas escribir código backend

Consultas como: GET http://localhost:3000/Medicamento

Filtrar: GET http://localhost:3000/Medicamento?precio_venta=gt.10

Insertar: POST http://localhost:3000/Usuario

2. pgAdmin (http://localhost:5050)
Qué es: Interfaz web para administrar PostgreSQL

Para qué sirve:

Ver y editar tus tablas gráficamente

Ejecutar consultas SQL

Gestionar usuarios y permisos

Login: admin@sigfarma.com / admin

3. PostgreSQL (localhost:5432)
Qué es: Tu base de datos principal

Para qué sirve:

Almacenar todos los datos de SIGFARMA

Conexión directa desde aplicaciones

# Ejecutar el proyecto
docker-compose up -d

# Probar las tablas via PostgREST
curl http://localhost:3000/Medicamento
curl http://localhost:3000/Usuario
curl http://localhost:3000/Venta

# Filtrar medicamentos caros
curl "http://localhost:3000/Medicamento?precio_venta=gt.10"

# Ver detalles de ventas con joins implícitos
curl "http://localhost:3000/DetalleVenta?select=*,Venta(*),Lote(*)"