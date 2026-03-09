# Construir imagen

podman build \
--rm \
-t web-api:1.0.0 \
-f Containerfile .

podman build -t web-api:1.0.0 -f Containerfile .

# Eliminar imagenes temporales
podman image prune -f