restore:
	dotnet restore

build:
	dotnet build --configuration Release

pruebas:
	dotnet test --verbosity normal

publicar:
	dotnet publish --configuration Release --output publish
