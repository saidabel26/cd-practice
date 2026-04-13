# Usar imagen oficial de Node.js (versión ligera Alpine)
FROM node:18-alpine

# Crear directorio de la aplicación
WORKDIR /app

# Copiar archivos de la aplicación
COPY package.json ./
COPY app.js ./

# Exponer el puerto
EXPOSE 3000

# Comando para iniciar la aplicación
CMD ["node", "app.js"]
