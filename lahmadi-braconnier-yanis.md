# TP Flutter - Mini Jeu Clicker

## Informations étudiant

- **Prénom** : Yanis
- **Nom** : LAHMADI BRACONNIER
- **Classe** : ESGI2
- **Année** : 2025-2026

## Présentation du projet

Ce projet est un mini jeu de type "clicker" développé avec Flutter. L'application permet au joueur de gagner des points en cliquant sur un bouton, et de débloquer progressivement des machines automatiques qui génèrent des points de manière passive.

### Architecture technique

L'application est structurée autour de plusieurs composants principaux :

- **Deux pages principales** :
  - `SettingsPage` : Page de paramètres permettant de configurer le pseudo du joueur et de consulter le score actuel
  - `GamePage` : Page de jeu principale avec le bouton de clic et l'affichage des machines automatiques

- **Gestion d'état avec Provider** :
  - Utilisation du package `provider` pour la gestion d'état réactive
  - Classe `GameState` héritant de `ChangeNotifier` pour gérer :
    - Le nom/pseudo du joueur
    - Le score courant
    - La liste des machines débloquées et leur configuration
    - Les mécanismes de déblocage et d'amélioration des machines

- **Router Flutter** :
  - Utilisation de `MaterialApp` avec un système de routes nommées
  - Routes définies : `/settings` (page initiale) et `/game`
  - Navigation entre les pages via `Navigator.pushReplacementNamed()`

- **Widgets structurés** :
  - Utilisation de widgets Flutter standards : `Center`, `Row`, `Column`, `Padding`, `Card`, `ElevatedButton`, etc.
  - Interface responsive et structurée avec Material Design 3

### Fonctionnalités implémentées

1. **Système de clic manuel** :
   - Bouton principal permettant d'incrémenter le score de +1 à chaque clic
   - Mise à jour en temps réel de l'affichage du score

2. **Système de machines automatiques** :
   - Déblocage progressif de machines selon le score atteint :
     - Machine Basique : débloquée à 10 points (+1 point toutes les 10 secondes)
     - Machine Avancée : débloquée à 50 points (+2 points toutes les 8 secondes)
     - Machine Supérieure : débloquée à 100 points (+5 points toutes les 5 secondes)
   - Mise à jour automatique du score en temps réel lorsque les machines génèrent des points
   - Système d'amélioration des machines (augmentation des points par tick contre un coût en points)

3. **Page de paramètres** :
   - Champ de saisie pour le pseudo du joueur
   - Affichage du score actuel et du nombre de machines débloquées
   - Bouton de réinitialisation du jeu
   - Navigation vers la page de jeu

4. **Page de jeu** :
   - Affichage du pseudo et du score en temps réel
   - Bouton de clic principal
   - Liste des machines débloquées avec leurs caractéristiques
   - Boutons d'amélioration pour chaque machine (si le score est suffisant)
   - Indicateur de progression pour débloquer la prochaine machine

## État d'avancement

### Fonctionnalités réalisées ✅

- [x] Structure du projet Flutter avec organisation en fichiers séparés
- [x] Configuration du router avec `MaterialApp` et routes nommées
- [x] Implémentation de deux pages (`SettingsPage` et `GamePage`)
- [x] Utilisation de widgets structurés (`Center`, `Row`, `Column`, `Padding`, `Card`, etc.)
- [x] Mise en place de la gestion d'état avec `provider` et `ChangeNotifier`
- [x] Système de clic manuel fonctionnel
- [x] Système de machines automatiques avec génération de points en temps réel
- [x] Déblocage progressif des machines selon le score
- [x] Système d'amélioration des machines
- [x] Page de paramètres avec configuration du pseudo
- [x] Mise à jour réactive de l'interface (score, machines, etc.)
- [x] Code propre avec noms de variables/fonctions clairs
- [x] Découpage logique en fichiers (`main.dart`, `state/game_state.dart`, `pages/settings_page.dart`, `pages/game_page.dart`)

### Fonctionnalités optionnelles (non requises)

- [ ] Persistance des données (sauvegarde du score et des machines)
- [ ] Animations lors des clics
- [ ] Statistiques détaillées
- [ ] Thèmes personnalisables

## Lien vers le dépôt Git

**URL du dépôt** : `https://github.com/hopesterr/tpflutterlbryanis`

### Informations sur le dépôt

- Le code source complet est disponible sur la **branche par défaut** (généralement `main` ou `master`)
- Le projet est clonable, installable et démarrable avec les commandes standard Flutter :
  ```bash
  git clone https://github.com/hopesterr/tpflutterlbryanis
  cd tpflutterlbryanis
  flutter pub get
  flutter run
  ```

## Structure du projet

```
TPFlutter/
├── lib/
│   ├── main.dart                    # Point d'entrée de l'application
│   ├── state/
│   │   └── game_state.dart         # Gestion d'état avec ChangeNotifier
│   └── pages/
│       ├── settings_page.dart      # Page de paramètres
│       └── game_page.dart          # Page de jeu
├── pubspec.yaml                     # Dépendances du projet
├── README.md                        # Documentation du projet
├── .gitignore                       # Fichiers ignorés par Git
├── lahmadi-braconnier-yanis.md      # Ce fichier de rendu
└── [autres fichiers de documentation]
```

## Dépendances utilisées

- `flutter` : SDK Flutter
- `provider: ^6.1.1` : Gestion d'état réactive

## Instructions de lancement

1. Cloner le dépôt Git (une fois créé)
2. Installer les dépendances : `flutter pub get`
3. Lancer l'application : `flutter run` ou `flutter run -d chrome` pour tester dans le navigateur
4. L'application démarre sur la page de paramètres où vous pouvez configurer votre pseudo
5. Cliquer sur "Lancer le jeu" pour accéder à la page de jeu
6. Cliquer sur le bouton principal pour gagner des points
7. Atteindre 10 points pour débloquer la première machine automatique

## Notes techniques

- Le projet utilise Flutter avec Material Design 3
- La gestion d'état est assurée par le package `provider`
- Les machines automatiques utilisent un système de timer pour générer des points périodiquement
- Le code est organisé de manière modulaire pour faciliter la maintenance

---

**Date de rendu** : [À compléter avec la date de rendu du TP]

**Dépôt GitHub** : https://github.com/hopesterr/tpflutterlbryanis

**Étudiant** : Yanis LAHMADI BRACONNIER

