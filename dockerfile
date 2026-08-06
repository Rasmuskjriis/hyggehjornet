# Efficient dockerfile Taken from here: https://github.com/abmdev86/blazor-server-docker/blob/main/Dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
WORKDIR /app
EXPOSE 8080
#EXPOSE 80
#EXPOSE 443

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY ["hyggehylden.csproj", "."]
RUN dotnet restore "hyggehylden.csproj"
COPY . .
RUN dotnet build "hyggehylden.csproj" -c Release -o /app/build

FROM build AS publish
RUN dotnet publish "hyggehylden.csproj" -c Release -o /app/publish

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "hyggehylden.dll"]