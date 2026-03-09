# =====================================
# ETAPA BUILD
# =====================================
FROM registry.redhat.io/ubi8/dotnet-80 AS build

WORKDIR /src

ENV NUGET_PACKAGES=/tmp/nuget-packages

# Copiar solo el csproj (cache restore)
COPY --chown=1001:0 WebApp.csproj .

USER 1001

# Limpieza defensiva
RUN rm -rf obj bin

RUN dotnet restore WebApp.csproj \
    -r linux-x64 \
    /p:PublishReadyToRun=true

# Copiar el resto del código
COPY --chown=1001:0 . .

RUN dotnet publish WebApp.csproj \
    -c Release \
    -o /tmp/publish \
    -r linux-x64 \
    --no-restore \
    /p:PublishReadyToRun=true \
    --self-contained false

# =====================================
# ETAPA RUNTIME
# =====================================
FROM registry.redhat.io/rhel8/dotnet-80-runtime AS runtime

WORKDIR /app

COPY --from=build /tmp/publish .

USER 1001

ENV ASPNETCORE_URLS=http://+:8080 \
    ASPNETCORE_ENVIRONMENT=Production \
    DOTNET_RUNNING_IN_CONTAINER=true \
    DOTNET_EnableDiagnostics=0

EXPOSE 8080

ENTRYPOINT ["dotnet", "WebApp.dll"]
