FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
EXPOSE 8080

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["WorkFlowHub.Api/WorkFlowHub.Api.csproj", "WorkFlowHub.Api/"]
RUN dotnet restore "WorkFlowHub.Api/WorkFlowHub.Api.csproj"
COPY . .
WORKDIR "/src/WorkFlowHub.Api"
RUN dotnet build -c Release -o /app/build

FROM build AS publish
RUN dotnet publish -c Release -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "WorkFlowHub.Api.dll"]
