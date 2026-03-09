1. Crear contenedor modo Production
podman run -d \
  --name my-web-api \
  -p 8081:8080 \
  -e ASPNETCORE_ENVIRONMENT="Development" \
  web-api:1.0.0

podman run -d --name my-web-api -p 8081:8080 -e ASPNETCORE_ENVIRONMENT="Development" web-api:1.0.0