# Hola Mundo - Práctica CD con Docker

Aplicación web "Hola Mundo" contenerizada con Docker.

## Estructura del proyecto

```
cd-practice/
├── .github/
│   └── workflows/
│       └── cd.yml        # Pipeline de CD (GitHub Actions)
├── app.js                # Servidor web Node.js
├── package.json          # Configuración del proyecto
├── Dockerfile            # Definición de la imagen Docker
├── .dockerignore         # Archivos excluidos del build
└── README.md             # Este archivo
```

## 1. Ejecutar localmente (sin Docker)

```bash
node app.js
```

Visitar: http://localhost:3000

## 2. Construir imagen Docker

```bash
docker build -t hola-mundo-app .
```

## 3. Ejecutar contenedor Docker

```bash
docker run -d -p 3000:3000 --name hola-mundo hola-mundo-app
```

Visitar: http://localhost:3000

### Etiquetar la imagen

```bash
docker tag hola-mundo-app TU_USUARIO_DOCKERHUB/hola-mundo-app:latest
```

## 4. Pipeline de CD con GitHub Actions

El archivo `.github/workflows/cd.yml` automatiza dos tareas al hacer push a `main`:

1. **Build & Push a Docker Hub** — Construye la imagen y la sube a Docker Hub con los tags `latest` y el SHA del commit.
2. **Deploy a Render.com** — Dispara un deploy automático en Render una vez la imagen se sube exitosamente.

### Configurar Secrets en GitHub

Ve a tu repositorio en GitHub → **Settings** → **Secrets and variables** → **Actions** → **New repository secret** y agrega:

| Secret | Descripción | Cómo obtenerlo |
|--------|-------------|----------------|
| `DOCKERHUB_USERNAME` | Tu usuario de Docker Hub | Tu nombre de usuario en [hub.docker.com](https://hub.docker.com) |
| `DOCKERHUB_TOKEN` | Token de acceso de Docker Hub | Docker Hub → Account Settings → Security → New Access Token |
| `RENDER_SERVICE_ID` | ID del servicio en Render | Render Dashboard → Tu servicio → Settings → el ID está en la URL (`srv-xxxxx`) |
| `RENDER_API_KEY` | API Key de Render | Render → Account Settings → API Keys → Create API Key |

### Crear servicio en Render.com

1. Ir a [render.com](https://render.com) y crear cuenta
2. Crear un nuevo **Web Service**
3. Conectar el repositorio de GitHub
4. Configurar:
   - **Environment**: Docker
   - **Branch**: main
5. Copiar el **Service ID** de la URL (formato: `srv-xxxxxxxxxx`)

## Comandos útiles

| Comando | Descripción |
|---------|-------------|
| `docker ps` | Ver contenedores en ejecución |
| `docker stop hola-mundo` | Detener el contenedor |
| `docker rm hola-mundo` | Eliminar el contenedor |
| `docker images` | Ver imágenes locales |
| `docker rmi hola-mundo-app` | Eliminar la imagen |
