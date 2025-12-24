# Docker para Sistema Legado (PHP 7.0 + Apache)

Este proyecto contiene la configuración necesaria para desplegar su sistema legado en un entorno contenerizado con PHP 7.0.33 y Apache.

## Estructura del Proyecto

- `Dockerfile`: Definición del entorno (NO MODIFICAR a menos que necesite extensiones extra).
- `src/`: Carpeta donde debe residir el código fuente de su sistema.

## Pasos para Despliegue en Nueva Instalación

### 1. Preparar el Código Fuente
1. Elimine el archivo `src/index.php` que viene de ejemplo.
2. Copie **todos** los archivos de su sistema legado (sus `.php`, `.html`, carpetas de `css`, `js`, etc.) dentro de la carpeta `src/`.
   - Ejemplo: Debería tener `src/index.php`, `src/login.php`, `src/assets/...`, etc.

### 2. Construir la Imagen (Build)
Abra una terminal en esta carpeta y ejecute:

```bash
docker build -t mi-sistema-legado .
```

*Nota: Puede cambiar `mi-sistema-legado` por el nombre que prefiera para su aplicación.*

### 3. Ejecutar el Contenedor
Para arrancar el sistema en el puerto 80 del servidor nuevo:

```bash
docker run -d -p 80:80 --name app-produccion --restart always mi-sistema-legado
```

- `-d`: Ejecuta en segundo plano.
- `-p 80:80`: Mapea el puerto 80 del servidor al 80 del contenedor.
- `--name app-produccion`: Nombre para identificar el contenedor.
- `--restart always`: Si el servidor se reinicia, el sistema volverá a arrancar automáticamente.

## Mantenimiento

### Ver logs
```bash
docker logs -f app-produccion
```

### Entrar al contenedor (para debug)
```bash
docker exec -it app-produccion bash
```
