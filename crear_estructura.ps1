# ============================================================
#  crear_estructura.ps1
#  Ejecutar en: C:\andina\ds2\unidad2\aees_acustico
#  Comando: .\crear_estructura.ps1
# ============================================================

$carpetas = @(
    # CORE
    "lib\core\di",
    "lib\core\router",
    "lib\core\theme",
    "lib\core\error",
    "lib\core\network",
    "lib\core\database\daos",
    "lib\core\security",
    "lib\core\sync",
    "lib\core\providers",

    # AUTH
    "lib\features\auth\data\datasources",
    "lib\features\auth\data\repositories",
    "lib\features\auth\domain\entities",
    "lib\features\auth\domain\repositories",
    "lib\features\auth\domain\usecases",
    "lib\features\auth\presentation\pages",
    "lib\features\auth\presentation\providers",
    "lib\features\auth\presentation\widgets",

    # EQUIPOS
    "lib\features\equipos\data\datasources",
    "lib\features\equipos\data\repositories",
    "lib\features\equipos\data\models",
    "lib\features\equipos\domain\entities",
    "lib\features\equipos\domain\repositories",
    "lib\features\equipos\domain\usecases",
    "lib\features\equipos\presentation\pages",
    "lib\features\equipos\presentation\providers",
    "lib\features\equipos\presentation\widgets",

    # COMBOS
    "lib\features\combos\data\datasources",
    "lib\features\combos\data\repositories",
    "lib\features\combos\domain\entities",
    "lib\features\combos\domain\repositories",
    "lib\features\combos\domain\usecases",
    "lib\features\combos\presentation\pages",
    "lib\features\combos\presentation\providers",

    # RESERVAS
    "lib\features\reservas\data\datasources",
    "lib\features\reservas\data\repositories",
    "lib\features\reservas\domain\entities",
    "lib\features\reservas\domain\repositories",
    "lib\features\reservas\domain\usecases",
    "lib\features\reservas\presentation\pages",
    "lib\features\reservas\presentation\providers",

    # CLIENTES
    "lib\features\clientes\data\datasources",
    "lib\features\clientes\data\repositories",
    "lib\features\clientes\domain\entities",
    "lib\features\clientes\domain\repositories",
    "lib\features\clientes\domain\usecases",
    "lib\features\clientes\presentation\pages",
    "lib\features\clientes\presentation\providers",

    # UBICACION
    "lib\features\ubicacion\data\datasources",
    "lib\features\ubicacion\data\repositories",
    "lib\features\ubicacion\domain\entities",
    "lib\features\ubicacion\domain\repositories",
    "lib\features\ubicacion\domain\usecases",
    "lib\features\ubicacion\presentation\pages",
    "lib\features\ubicacion\presentation\providers",

    # CAMARA
    "lib\features\camara\data\datasources",
    "lib\features\camara\data\repositories",
    "lib\features\camara\domain\entities",
    "lib\features\camara\domain\repositories",
    "lib\features\camara\domain\usecases",
    "lib\features\camara\presentation\pages",
    "lib\features\camara\presentation\providers",

    # HOME
    "lib\features\home\presentation\pages",
    "lib\features\home\presentation\widgets",

    # ASSETS
    "assets\images",
    "assets\icons",
    "assets\logo"
)

foreach ($carpeta in $carpetas) {
    New-Item -ItemType Directory -Force -Path $carpeta | Out-Null
    Write-Host "✅ $carpeta"
}

Write-Host ""
Write-Host "🎉 Estructura completa creada exitosamente" -ForegroundColor Green
