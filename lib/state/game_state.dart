import 'dart:async';
import 'package:flutter/foundation.dart';

/// Modèle représentant une machine automatique
class Machine {
  final String id;
  final String name;
  int pointsPerTick;
  int intervalSeconds;
  bool isActive;
  int _elapsedSeconds;

  Machine({
    required this.id,
    required this.name,
    required this.pointsPerTick,
    required this.intervalSeconds,
    this.isActive = true,
    int? elapsedSeconds,
  }) : _elapsedSeconds = elapsedSeconds ?? 0;

  int get elapsedSeconds => _elapsedSeconds;

  /// Incrémente le temps écoulé et retourne true si la machine doit générer des points
  bool tick() {
    if (!isActive) return false;
    _elapsedSeconds++;
    if (_elapsedSeconds >= intervalSeconds) {
      _elapsedSeconds = 0;
      return true;
    }
    return false;
  }

  Machine copyWith({
    String? id,
    String? name,
    int? pointsPerTick,
    int? intervalSeconds,
    bool? isActive,
    int? elapsedSeconds,
  }) {
    return Machine(
      id: id ?? this.id,
      name: name ?? this.name,
      pointsPerTick: pointsPerTick ?? this.pointsPerTick,
      intervalSeconds: intervalSeconds ?? this.intervalSeconds,
      isActive: isActive ?? this.isActive,
      elapsedSeconds: elapsedSeconds ?? _elapsedSeconds,
    );
  }
}

/// État global du jeu géré via ChangeNotifier
class GameState extends ChangeNotifier {
  String _playerName = 'Joueur';
  int _score = 0;
  final List<Machine> _machines = [];
  Timer? _gameTimer;

  // Getters
  String get playerName => _playerName;
  int get score => _score;
  List<Machine> get machines => List.unmodifiable(_machines);

  GameState() {
    _startGameTimer();
  }

  /// Met à jour le nom du joueur
  void setPlayerName(String name) {
    if (name.trim().isNotEmpty) {
      _playerName = name.trim();
      notifyListeners();
    }
  }

  /// Ajoute des points au score
  void addScore(int points) {
    _score += points;
    notifyListeners();
  }

  /// Incrémente le score de 1 (clic manuel)
  void incrementScore() {
    addScore(1);
  }

  /// Débloque une nouvelle machine si le score est suffisant
  void checkAndUnlockMachines() {
    // Machine 1 : débloquée à 10 points
    if (_score >= 10 && !_hasMachine('machine_1')) {
      _machines.add(Machine(
        id: 'machine_1',
        name: 'Machine Basique',
        pointsPerTick: 1,
        intervalSeconds: 10,
      ));
      notifyListeners();
    }

    // Machine 2 : débloquée à 50 points
    if (_score >= 50 && !_hasMachine('machine_2')) {
      _machines.add(Machine(
        id: 'machine_2',
        name: 'Machine Avancée',
        pointsPerTick: 2,
        intervalSeconds: 8,
      ));
      notifyListeners();
    }

    // Machine 3 : débloquée à 100 points
    if (_score >= 100 && !_hasMachine('machine_3')) {
      _machines.add(Machine(
        id: 'machine_3',
        name: 'Machine Supérieure',
        pointsPerTick: 5,
        intervalSeconds: 5,
      ));
      notifyListeners();
    }
  }

  /// Vérifie si une machine existe déjà
  bool _hasMachine(String id) {
    return _machines.any((m) => m.id == id);
  }

  /// Améliore une machine (augmente les points par tick)
  void upgradeMachine(String machineId) {
    final index = _machines.indexWhere((m) => m.id == machineId);
    if (index != -1) {
      final machine = _machines[index];
      final upgradeCost = machine.pointsPerTick * 10;
      if (_score >= upgradeCost) {
        _score -= upgradeCost;
        _machines[index] = machine.copyWith(
          pointsPerTick: machine.pointsPerTick + 1,
        );
        notifyListeners();
      }
    }
  }

  /// Démarre le timer qui fait tourner les machines
  void _startGameTimer() {
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      bool shouldNotify = false;

      // Fait progresser chaque machine et génère des points si nécessaire
      for (var i = 0; i < _machines.length; i++) {
        final machine = _machines[i];
        if (machine.tick()) {
          _score += machine.pointsPerTick;
          shouldNotify = true;
        }
      }

      if (shouldNotify) {
        notifyListeners();
      }

      // Vérifie les déblocages de machines
      checkAndUnlockMachines();
    });
  }

  /// Réinitialise le jeu
  void reset() {
    _score = 0;
    _machines.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }
}

