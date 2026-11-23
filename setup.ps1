param(
    [switch]$Start
)

$ErrorActionPreference = "Stop"

$envExample = Join-Path $PSScriptRoot ".env.example"
$envFile = Join-Path $PSScriptRoot ".env"

if (-not (Test-Path $envExample)) {
    throw "No se encuentra .env.example"
}

if (-not (Test-Path $envFile)) {
    $password = -join (([char[]]"abcdefghijkmnopqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789") | Get-Random -Count 32)
    $content = Get-Content -Raw $envExample
    $content = $content -replace "CAMBIAR_POR_UNA_CLAVE_LOCAL", $password
    Set-Content -Path $envFile -Value $content -Encoding UTF8
    Write-Host "Creado .env con una contraseña local aleatoria."
} else {
    Write-Host "Se conserva el archivo .env existente."
}

Write-Host "Siguiente paso: docker compose up --build -d"

if ($Start) {
    docker compose up --build -d
}
