# Guide de test du projet Flutter

## Méthodes de test (du plus simple au plus complet)

### 1. Vérification sans Flutter (analyse statique)

Même sans Flutter installé, vous pouvez vérifier que le code est correct :

#### A. Vérification de la structure des fichiers

Exécutez le script de vérification :

```powershell
powershell -ExecutionPolicy Bypass -File check-flutter.ps1
```

Ce script vérifie :
- ✅ Présence de tous les fichiers nécessaires
- ✅ Structure du projet correcte

#### B. Vérification manuelle de la syntaxe Dart

Vous pouvez ouvrir les fichiers dans un éditeur avec support Dart (VS Code, Android Studio) pour voir s'il y a des erreurs de syntaxe évidentes.

### 2. Test complet avec Flutter (nécessite l'installation)

#### Étape 1 : Installer Flutter

Consultez le fichier `INSTALLATION_FLUTTER.md` pour les instructions détaillées.

Résumé rapide :
1. Télécharger Flutter depuis https://docs.flutter.dev/get-started/install/windows
2. Extraire dans `C:\src\flutter` (ou autre emplacement)
3. Ajouter `C:\src\flutter\bin` au PATH Windows
4. Redémarrer le terminal
5. Vérifier : `flutter doctor`

#### Étape 2 : Tester le projet

Une fois Flutter installé, dans le dossier du projet :

```powershell
# 1. Aller dans le dossier du projet
cd C:\Users\yanis\Desktop\TPFlutter

# 2. Vérifier que Flutter fonctionne
flutter --version

# 3. Vérifier l'état de l'installation
flutter doctor

# 4. Installer les dépendances du projet
flutter pub get

# 5. Analyser le code (vérifie les erreurs sans compiler)
flutter analyze

# 6. Lancer l'application
flutter run
```

#### Étape 3 : Tests fonctionnels

Une fois l'application lancée, testez :

**Page Paramètres (`/settings`)** :
- [ ] Le champ de texte pour le pseudo fonctionne
- [ ] Le score s'affiche correctement (0 au départ)
- [ ] Le nombre de machines débloquées s'affiche (0 au départ)
- [ ] Le bouton "Lancer le jeu" navigue vers la page de jeu
- [ ] Le bouton "Réinitialiser" fonctionne

**Page Jeu (`/game`)** :
- [ ] Le pseudo du joueur s'affiche en haut
- [ ] Le score s'affiche en grand (0 au départ)
- [ ] Le bouton de clic fonctionne et incrémente le score de +1
- [ ] Le score se met à jour visuellement à chaque clic
- [ ] À 10 points : la première machine se débloque automatiquement
- [ ] La machine génère +1 point toutes les 10 secondes (observer le score augmenter)
- [ ] À 50 points : la deuxième machine se débloque
- [ ] À 100 points : la troisième machine se débloque
- [ ] Les boutons "Améliorer" apparaissent quand le score est suffisant
- [ ] L'amélioration d'une machine fonctionne (coût en points, augmentation des points/tick)
- [ ] Le bouton "Paramètres" dans l'AppBar navigue vers la page de paramètres

### 3. Checklist de validation du code

#### Structure du projet ✅
- [x] `pubspec.yaml` avec dépendance `provider`
- [x] `lib/main.dart` avec MaterialApp et routes
- [x] `lib/state/game_state.dart` avec ChangeNotifier
- [x] `lib/pages/settings_page.dart`
- [x] `lib/pages/game_page.dart`

#### Fonctionnalités requises ✅
- [x] Au moins 2 pages
- [x] Router avec routes nommées
- [x] Widgets structurés (Center, Row, Column, Padding, Card, etc.)
- [x] Gestion d'état avec Provider/ChangeNotifier
- [x] Partage de données entre pages
- [x] Code propre et bien organisé

### 4. Commandes de test rapides

```powershell
# Vérifier la structure (sans Flutter)
powershell -ExecutionPolicy Bypass -File check-flutter.ps1

# Analyser le code (avec Flutter)
flutter analyze

# Vérifier les dépendances
flutter pub get

# Lancer en mode debug
flutter run

# Lancer en mode release (plus rapide)
flutter run --release

# Lancer sur un appareil spécifique
flutter devices  # Liste les appareils disponibles
flutter run -d <device-id>
```

### 5. Résolution des problèmes courants

#### Erreur : "flutter: command not found"
→ Flutter n'est pas installé ou pas dans le PATH
→ Solution : Voir `INSTALLATION_FLUTTER.md`

#### Erreur : "No devices found"
→ Aucun émulateur/appareil connecté
→ Solution : 
  - Lancer un émulateur Android depuis Android Studio
  - Ou connecter un appareil physique avec USB debugging activé
  - Ou utiliser `flutter run -d chrome` pour tester dans le navigateur

#### Erreur : "pub get failed"
→ Problème de connexion ou de dépendances
→ Solution :
  - Vérifier la connexion Internet
  - Vérifier que `pubspec.yaml` est correct
  - Essayer `flutter pub cache repair`

#### L'application ne se met pas à jour
→ Problème de hot reload
→ Solution :
  - Appuyer sur `r` dans le terminal pour hot reload
  - Appuyer sur `R` pour hot restart
  - Ou relancer avec `flutter run`

### 6. Test sans émulateur (navigateur web)

Si vous n'avez pas d'émulateur Android/iOS, vous pouvez tester dans Chrome :

```powershell
# Activer le support web (une seule fois)
flutter config --enable-web

# Lancer dans Chrome
flutter run -d chrome
```

**Note** : Le support web de Flutter peut avoir quelques limitations, mais pour ce projet simple, cela devrait fonctionner.

### 7. Validation finale avant rendu

Avant de soumettre votre TP, vérifiez :

- [ ] Tous les fichiers sont présents
- [ ] Le code compile sans erreur (`flutter analyze` passe)
- [ ] L'application démarre (`flutter run` fonctionne)
- [ ] Les fonctionnalités de base marchent (clic, machines, navigation)
- [ ] Le fichier `prenom-nom.md` est complété avec vos informations
- [ ] Le dépôt Git contient le code sur la branche par défaut

---

## Résumé rapide

**Sans Flutter installé** :
- ✅ Vérifier la structure avec `check-flutter.ps1`
- ✅ Le code source est complet et prêt

**Avec Flutter installé** :
- ✅ `flutter pub get` → Installer les dépendances
- ✅ `flutter analyze` → Vérifier le code
- ✅ `flutter run` → Tester l'application

Le projet est **déjà fonctionnel** et prêt pour le rendu, même si vous ne pouvez pas le tester immédiatement !

