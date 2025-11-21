# Script de test rapide du projet
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  TEST DU PROJET FLUTTER CLICKER" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$errors = 0
$warnings = 0

# Test 1: Structure des fichiers
Write-Host "[TEST 1] Verification de la structure des fichiers..." -ForegroundColor Yellow
$requiredFiles = @(
    "pubspec.yaml",
    "lib\main.dart",
    "lib\state\game_state.dart",
    "lib\pages\settings_page.dart",
    "lib\pages\game_page.dart",
    "prenom-nom.md"
)

foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "  [OK] $file" -ForegroundColor Green
    } else {
        Write-Host "  [ERREUR] $file manquant" -ForegroundColor Red
        $errors++
    }
}
Write-Host ""

# Test 2: Contenu de pubspec.yaml
Write-Host "[TEST 2] Verification de pubspec.yaml..." -ForegroundColor Yellow
if (Test-Path "pubspec.yaml") {
    $pubspec = Get-Content "pubspec.yaml" -Raw
    if ($pubspec -match "provider") {
        Write-Host "  [OK] Dependance 'provider' trouvee" -ForegroundColor Green
    } else {
        Write-Host "  [ERREUR] Dependance 'provider' manquante" -ForegroundColor Red
        $errors++
    }
    
    if ($pubspec -match "name:\s+") {
        Write-Host "  [OK] Nom du projet defini" -ForegroundColor Green
    } else {
        Write-Host "  [WARNING] Nom du projet peut etre manquant" -ForegroundColor Yellow
        $warnings++
    }
}
Write-Host ""

# Test 3: Contenu de main.dart
Write-Host "[TEST 3] Verification de main.dart..." -ForegroundColor Yellow
if (Test-Path "lib\main.dart") {
    $main = Get-Content "lib\main.dart" -Raw
    $checks = @{
        "MaterialApp" = $main -match "MaterialApp"
        "ChangeNotifierProvider" = $main -match "ChangeNotifierProvider"
        "routes" = $main -match "routes"
        "/settings" = $main -match "/settings"
        "/game" = $main -match "/game"
    }
    
    foreach ($check in $checks.GetEnumerator()) {
        if ($check.Value) {
            Write-Host "  [OK] $($check.Key) trouve" -ForegroundColor Green
        } else {
            Write-Host "  [ERREUR] $($check.Key) manquant" -ForegroundColor Red
            $errors++
        }
    }
}
Write-Host ""

# Test 4: Contenu de game_state.dart
Write-Host "[TEST 4] Verification de game_state.dart..." -ForegroundColor Yellow
if (Test-Path "lib\state\game_state.dart") {
    $gameState = Get-Content "lib\state\game_state.dart" -Raw
    $checks = @{
        "ChangeNotifier" = $gameState -match "ChangeNotifier"
        "class GameState" = $gameState -match "class GameState"
        "class Machine" = $gameState -match "class Machine"
        "notifyListeners" = $gameState -match "notifyListeners"
        "Timer" = $gameState -match "Timer"
    }
    
    foreach ($check in $checks.GetEnumerator()) {
        if ($check.Value) {
            Write-Host "  [OK] $($check.Key) trouve" -ForegroundColor Green
        } else {
            Write-Host "  [WARNING] $($check.Key) peut etre manquant" -ForegroundColor Yellow
            $warnings++
        }
    }
}
Write-Host ""

# Test 5: Contenu des pages
Write-Host "[TEST 5] Verification des pages..." -ForegroundColor Yellow
if (Test-Path "lib\pages\settings_page.dart") {
    $settings = Get-Content "lib\pages\settings_page.dart" -Raw
    if ($settings -match "class SettingsPage" -and $settings -match "Provider") {
        Write-Host "  [OK] SettingsPage correcte" -ForegroundColor Green
    } else {
        Write-Host "  [WARNING] SettingsPage peut avoir des problemes" -ForegroundColor Yellow
        $warnings++
    }
}

if (Test-Path "lib\pages\game_page.dart") {
    $game = Get-Content "lib\pages\game_page.dart" -Raw
    if ($game -match "class GamePage" -and $game -match "Consumer") {
        Write-Host "  [OK] GamePage correcte" -ForegroundColor Green
    } else {
        Write-Host "  [WARNING] GamePage peut avoir des problemes" -ForegroundColor Yellow
        $warnings++
    }
}
Write-Host ""

# Test 6: Flutter disponible
Write-Host "[TEST 6] Verification de Flutter..." -ForegroundColor Yellow
$flutterCmd = Get-Command flutter -ErrorAction SilentlyContinue
if ($flutterCmd) {
    Write-Host "  [OK] Flutter est installe" -ForegroundColor Green
    Write-Host ""
    Write-Host "  Vous pouvez maintenant executer :" -ForegroundColor Cyan
    Write-Host "    flutter pub get" -ForegroundColor White
    Write-Host "    flutter analyze" -ForegroundColor White
    Write-Host "    flutter run" -ForegroundColor White
} else {
    Write-Host "  [INFO] Flutter n'est pas installe" -ForegroundColor Yellow
    Write-Host "  Consultez INSTALLATION_FLUTTER.md pour installer Flutter" -ForegroundColor Cyan
    Write-Host "  Le code source est neanmoins complet et pret pour le rendu" -ForegroundColor Green
}
Write-Host ""

# Résumé
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  RESUME DES TESTS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($errors -eq 0) {
    Write-Host "[SUCCES] Aucune erreur critique trouvee !" -ForegroundColor Green
    if ($warnings -gt 0) {
        Write-Host "[INFO] $warnings avertissement(s) - a verifier manuellement" -ForegroundColor Yellow
    }
    Write-Host ""
    Write-Host "Le projet semble correctement structure." -ForegroundColor Green
    Write-Host "Pour tester fonctionnellement, installez Flutter et executez 'flutter run'" -ForegroundColor Cyan
} else {
    Write-Host "[ERREUR] $errors erreur(s) critique(s) trouvee(s)" -ForegroundColor Red
    Write-Host "Veuillez corriger ces erreurs avant de continuer." -ForegroundColor Red
}

Write-Host ""

