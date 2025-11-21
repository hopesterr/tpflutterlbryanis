# Script de verification de l'installation Flutter
Write-Host "=== Verification de l'installation Flutter ===" -ForegroundColor Cyan
Write-Host ""

# Verifier si Flutter est dans le PATH
Write-Host "1. Verification de Flutter dans le PATH..." -ForegroundColor Yellow
$flutterPath = Get-Command flutter -ErrorAction SilentlyContinue
if ($flutterPath) {
    Write-Host "   [OK] Flutter trouve : $($flutterPath.Source)" -ForegroundColor Green
    Write-Host ""
    Write-Host "2. Version de Flutter :" -ForegroundColor Yellow
    flutter --version
} else {
    Write-Host "   [ERREUR] Flutter n'est pas dans le PATH" -ForegroundColor Red
    Write-Host ""
    
    # Verifier les emplacements courants
    Write-Host "2. Recherche de Flutter dans les emplacements courants..." -ForegroundColor Yellow
    $commonPaths = @(
        "$env:LOCALAPPDATA\Android\flutter",
        "C:\src\flutter",
        "C:\flutter",
        "$env:USERPROFILE\flutter"
    )
    
    $found = $false
    foreach ($path in $commonPaths) {
        $flutterBat = Join-Path $path "bin\flutter.bat"
        if (Test-Path $flutterBat) {
            Write-Host "   [OK] Flutter trouve a : $path" -ForegroundColor Green
            Write-Host "   -> Ajoutez ce chemin au PATH : $path\bin" -ForegroundColor Yellow
            $found = $true
        }
    }
    
    if (-not $found) {
        Write-Host "   [ERREUR] Flutter n'a pas ete trouve" -ForegroundColor Red
        Write-Host ""
        Write-Host "3. Instructions d'installation :" -ForegroundColor Yellow
        Write-Host "   Consultez le fichier INSTALLATION_FLUTTER.md" -ForegroundColor Cyan
    }
}

Write-Host ""
Write-Host "=== Verification des dependances du projet ===" -ForegroundColor Cyan
Write-Host ""

# Verifier si pubspec.yaml existe
if (Test-Path "pubspec.yaml") {
    Write-Host "[OK] pubspec.yaml trouve" -ForegroundColor Green
} else {
    Write-Host "[ERREUR] pubspec.yaml non trouve" -ForegroundColor Red
}

# Verifier la structure des fichiers
Write-Host ""
Write-Host "Structure du projet :" -ForegroundColor Yellow
$files = @(
    "lib\main.dart",
    "lib\state\game_state.dart",
    "lib\pages\settings_page.dart",
    "lib\pages\game_page.dart"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "  [OK] $file" -ForegroundColor Green
    } else {
        Write-Host "  [ERREUR] $file manquant" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== Resume ===" -ForegroundColor Cyan
if ($flutterPath) {
    Write-Host "[OK] Flutter est installe et configure" -ForegroundColor Green
    Write-Host "  Vous pouvez executer : flutter pub get" -ForegroundColor Cyan
} else {
    Write-Host "[ERREUR] Flutter n'est pas installe ou configure" -ForegroundColor Red
    Write-Host "  Consultez INSTALLATION_FLUTTER.md pour les instructions" -ForegroundColor Cyan
}

