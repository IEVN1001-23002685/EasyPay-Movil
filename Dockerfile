FROM node:22-bookworm

# Instalar herramientas necesarias
RUN apt-get update && apt-get install -y \
    git \
    curl \
    watchman \
    openjdk-17-jdk \
    && rm -rf /var/lib/apt/lists/*

# Instalar Expo CLI
RUN npm install -g @expo/cli

# Directorio de trabajo
WORKDIR /app

# Exponer puertos de Expo
EXPOSE 8081
EXPOSE 19000
EXPOSE 19001
EXPOSE 19002

CMD ["bash"]