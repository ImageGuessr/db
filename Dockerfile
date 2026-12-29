# syntax=docker/dockerfile:1
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG SQLPACKAGE_VERSION=170.6.60
RUN dotnet tool install microsoft.sqlpackage --tool-path /tools --version "$SQLPACKAGE_VERSION"
WORKDIR /src
COPY . .
RUN dotnet build ImageGuessr.DB.sqlproj -c Release -o /out

FROM mcr.microsoft.com/dotnet/runtime:10.0
WORKDIR /app
COPY --from=build /tools /tools
COPY --from=build /out/ImageGuessr.DB.dacpac ./
COPY --chmod=755 docker-entrypoint.sh ./
# sqlpackage writes to the home directory
ENV HOME=/tmp
USER $APP_UID
ENTRYPOINT ["/app/docker-entrypoint.sh"]
