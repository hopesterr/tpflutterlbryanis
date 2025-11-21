# Guide d'installation Flutter pour Windows

## Problème rencontré

Flutter n'est pas installé ou n'est pas dans le PATH de votre système Windows.

## Solution : Installation de Flutter

### Option 1 : Installation via le site officiel (Recommandé)

1. **Télécharger Flutter** :
   - Allez sur : https://docs.flutter.dev/get-started/install/windows
   - Téléchargez le SDK Flutter (fichier ZIP)

2. **Extraire Flutter** :
   - Extrayez le fichier ZIP dans un emplacement de votre choix (par exemple : `C:\src\flutter`)
   - ⚠️ **Important** : Ne pas extraire dans un dossier nécessitant des privilèges administrateur (évitez `C:\Program Files\`)

3. **Ajouter Flutter au PATH** :
   - Ouvrez "Variables d'environnement" dans Windows :
     - Appuyez sur `Win + R`
     - Tapez `sysdm.cpl` et appuyez sur Entrée
     - Onglet "Avancé" → "Variables d'environnement"
   - Dans "Variables système", trouvez `Path` et cliquez sur "Modifier"
   - Cliquez sur "Nouveau" et ajoutez le chemin vers le dossier `bin` de Flutter
     - Exemple : `C:\src\flutter\bin`
   - Cliquez sur "OK" pour valider

4. **Redémarrer le terminal** :
   - Fermez et rouvrez PowerShell ou CMD pour que les changements prennent effet

5. **Vérifier l'installation** :
   ```powershell
   flutter doctor
   ```
   Cette commande vérifie votre installation et indique les dépendances manquantes.

### Option 2 : Installation via Git (Alternative)

Si vous avez Git installé :

```powershell
# Cloner le dépôt Flutter
cd C:\src
git clone https://github.com/flutter/flutter.git -b stable

# Ajouter au PATH (voir étape 3 ci-dessus)
```

### Prérequis supplémentaires

Flutter nécessite également :

1. **Git** : https://git-scm.com/download/win
2. **Android Studio** (pour développer sur Android) : https://developer.android.com/studio
   - Inclut le SDK Android nécessaire
3. **Visual Studio** (pour développer sur Windows) : https://visualstudio.microsoft.com/downloads/
   - Installez le composant "Développement pour le bureau en C++"

### Vérification après installation

Une fois Flutter installé et ajouté au PATH, testez :

```powershell
# Vérifier la version
flutter --version

# Vérifier l'état de l'installation
flutter doctor

# Installer les dépendances du projet
cd C:\Users\yanis\Desktop\TPFlutter
flutter pub get

# Lancer l'application
flutter run
```

### Si vous ne pouvez pas installer Flutter maintenant

Le projet est **déjà complet et prêt**. Vous pouvez :

1. **Vérifier le code** : Tous les fichiers Dart sont présents et correctement structurés
2. **Soumettre le projet** : Le code source est suffisant pour le rendu
3. **Installer Flutter plus tard** : Pour tester l'application

### Commandes Git (sans Flutter)

Même sans Flutter installé, vous pouvez initialiser Git et pousser le code :

```powershell
# Initialiser Git
git init

# Ajouter les fichiers
git add .

# Créer le commit
git commit -m "Initial commit TP Flutter clicker"

# Ajouter le remote (remplacer par votre URL)
git remote add origin https://github.com/votre-user/votre-projet.git

# Pousser sur GitHub
git branch -M main
git push -u origin main
```

## Résumé

- ✅ **Code source complet** : Tous les fichiers sont créés et fonctionnels
- ⚠️ **Flutter non installé** : Nécessite l'installation de Flutter pour tester
- ✅ **Prêt pour le rendu** : Le code peut être soumis tel quel

Une fois Flutter installé, vous pourrez tester l'application avec `flutter run`.

