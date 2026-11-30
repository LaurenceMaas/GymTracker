
# Stage 1: Build the application
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# Copy the solution and project files
COPY . .

# Restore NuGet dependencies
RUN dotnet restore GymTracker.sln

# Build and publish the server project
RUN dotnet publish GymTracker/GymTracker/GymTracker.csproj \
    -c Release \
    -o /app/publish \
    --no-restore


# Stage 2: Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final

WORKDIR /app

# Copy published application from build stage
COPY --from=build /app/publish .

# ASP.NET Core listens on port 8080
EXPOSE 8080

ENTRYPOINT ["dotnet", "GymTracker.dll"]
