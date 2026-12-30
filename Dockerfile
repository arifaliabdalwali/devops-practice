FROM mcr.microsoft.com/dotnet/sdk:11.0 AS build
WORKDIR /src
COPY DevOpsPractice.Api/DevOpsPractice.Api.csproj DevOpsPractice.Api/
RUN dotnet restore DevOpsPractice.Api/DevOpsPractice.Api.csproj
COPY DevOpsPractice.Api/ DevOpsPractice.Api/
RUN dotnet publish DevOpsPractice.Api/DevOpsPractice.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:11.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 8080
ENTRYPOINT ["dotnet", "DevOpsPractice.Api.dll"]
