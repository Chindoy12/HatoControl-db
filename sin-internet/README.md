# HatoControl sin internet

Corre todo HatoControl en un solo portátil: la base de datos PostgreSQL, el backend y la aplicación web. Sirve para mostrar el sistema donde no hay señal. Los datos quedan en el portátil; no se suben a la nube.

## Antes de salir (con internet, una sola vez)

1. Instala [Docker Desktop para Windows](https://www.docker.com/products/docker-desktop/) y reinicia si lo pide.
2. Ten los tres repositorios en la misma carpeta, al día:

   ```powershell
   cd C:\Users\JAIDER\OneDrive\Escritorio\HatoControl
   cd .\HatoControl-backend;  git pull; cd ..
   cd .\HatoControl-frontend; git pull; cd ..
   cd .\HatoControl-db;       git pull; cd ..
   ```

3. Abre Docker Desktop y espera a que diga que está corriendo (*Engine running*).
4. Construye y arranca todo:

   ```powershell
   cd C:\Users\JAIDER\OneDrive\Escritorio\HatoControl\HatoControl-db\sin-internet
   docker compose up -d --build
   ```

   La primera vez descarga cerca de 1 GB y tarda entre 10 y 20 minutos. Cuando termine, abre **http://localhost:8080** y prueba que entra.

Con eso ya queda todo guardado en el portátil.

## En la finca (sin internet)

1. Abre Docker Desktop y espera a que diga *Engine running*. Los servicios arrancan solos.
2. Abre **http://localhost:8080** en el navegador del portátil.

Si no abre, ejecuta otra vez `docker compose up -d` en la carpeta `sin-internet`.

### Usarlo desde los celulares

Los celulares y el portátil deben estar en la misma red Wi-Fi, aunque esa red no tenga internet. Lo más sencillo es activar el punto de acceso de un celular (con los datos apagados) y conectar ahí el portátil y los demás celulares.

1. En el portátil, busca su dirección con `ipconfig`: es la línea **Dirección IPv4** del adaptador Wi-Fi, por ejemplo `192.168.43.20`.
2. En cada celular abre **http://192.168.43.20:8080**, con la dirección de tu portátil.
3. Si Windows pregunta si permite el acceso de Docker a la red, elige **Permitir**, también en redes privadas y públicas.

## Datos

- Ya viene cargada la finca de ejemplo **La Esperanza**: entra con `jaider@laesperanza.example` y la contraseña `Esperanza26`.
- Cada ganadero puede registrar su propia finca con **Registrar mi finca**.
- Recuperar la contraseña por correo no funciona sin internet.
- Para apagar todo sin perder datos: `docker compose down`.
- Para borrar todos los datos y empezar de cero: `docker compose down -v`.

## Si cambia el código

Trae los cambios con `git pull` en los tres repositorios y vuelve a ejecutar `docker compose up -d --build`. Si solo cambió el código y no las dependencias, se puede reconstruir sin internet.
