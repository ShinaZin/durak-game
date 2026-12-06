import 'dart:math';
import 'common.dart';

class CardData {
  final String suit;
  final int power;

  const CardData(this.suit, this.power);

  bool beats(CardData other, String trumpSuit) {
    if (suit == other.suit) {
      return power > other.power;
    }
    return suit == trumpSuit && other.suit != trumpSuit;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CardData &&
        suit == other.suit &&
        power == other.power;
  }

  @override
  int get hashCode {
    return suit.hashCode ^ power.hashCode;
  }

  @override
  String toString() => '$power$suit';
}

class TablePair {
  final CardData attack;
  CardData? defense;
  TablePair(this.attack, [this.defense]);
}

enum GamePhase { attack, defend, gameOver }

class GameState {
  final List<CardData> playerHand;
  final List<CardData> enemyHand;
  final List<CardData> deck;
  late final String trumpSuit;
  final List<TablePair> table;
  int discardCount;
  bool playerAttacking;
  GamePhase phase;
  String? winner;

  GameState({Random? rng})
      : _rng = rng ?? Random(),
        playerHand = [],
        enemyHand = [],
        deck = [],
        table = [],
        discardCount = 0,
        playerAttacking = true,
        phase = GamePhase.attack {
    // Build the 36-card deck
    final List<CardData> fullDeck = [];
    for (var suit in [CardType.heart, CardType.diamond, CardType.club, CardType.spade]) {
      for (int power = 6; power <= 14; power++) {
        fullDeck.add(CardData(suit, power));
      }
    }

    // Shuffle
    fullDeck.shuffle(_rng);

    // Deal 6 to player
    for (int i = 0; i < 6; i++) {
      playerHand.add(fullDeck.removeLast());
    }
    // Deal 6 to enemy
    for (int i = 0; i < 6; i++) {
      enemyHand.add(fullDeck.removeLast());
    }
    // Remaining 24 to deck
    deck.addAll(fullDeck);

    // trumpSuit = deck.first.suit
    trumpSuit = deck.first.suit;

    // First attacker: find the lowest trump in both hands
    int? minTrumpPower;
    bool? minTrumpOwner; // true for player, false for enemy

    for (var c in playerHand) {
      if (c.suit == trumpSuit && (minTrumpPower == null || c.power < minTrumpPower)) {
        minTrumpPower = c.power;
        minTrumpOwner = true;
      }
    }
    for (var c in enemyHand) {
      if (c.suit == trumpSuit && (minTrumpPower == null || c.power < minTrumpPower)) {
        minTrumpPower = c.power;
        minTrumpOwner = false;
      }
    }

    if (minTrumpOwner == null) {
      playerAttacking = true;
    } else {
      playerAttacking = minTrumpOwner!;
    }
  }

  final Random _rng;

  List<int> get tableRanks => [
        for (var p in table) ...[p.attack.power, if (p.defense != null) p.defense!.power]
      ];
  bool get hasUnbeaten => table.any((p) => p.defense == null);
  List<CardData> get attackerHand => playerAttacking ? playerHand : enemyHand;
  List<CardData> get defenderHand => playerAttacking ? enemyHand : playerHand;
  /// Max attack cards this trick: min(6, defender hand size at trick start).
  /// Cards already spent on defenses no longer constrain the defender.
  int get attackLimit {
    final defended = table.where((p) => p.defense != null).length;
    final startHand = defenderHand.length + defended;
    return (6 < startHand) ? 6 : startHand;
  }

  bool canAttackWith(CardData c) {
    if (phase != GamePhase.attack || winner != null) return false;
    if (table.isEmpty) {
      return attackerHand.contains(c);
    } else {
      bool inTableRanks = tableRanks.contains(c.power);
      bool limitOk = table.length < attackLimit;
      return attackerHand.contains(c) && inTableRanks && limitOk;
    }
  }

  bool attack(CardData c) {
    if (!canAttackWith(c)) return false;
    int index = attackerHand.indexWhere((x) => x == c);
    attackerHand.removeAt(index);
    table.add(TablePair(c));
    phase = GamePhase.defend;
    return true;
  }

  bool canDefendWith(CardData c) {
    if (phase != GamePhase.defend || winner != null) return false;
    return defenderHand.contains(c) &&
        table.any((p) => p.defense == null && c.beats(p.attack, trumpSuit));
  }

  bool defend(CardData c) {
    if (!canDefendWith(c)) return false;
    for (var pair in table) {
      if (pair.defense == null && c.beats(pair.attack, trumpSuit)) {
        pair.defense = c;
        defenderHand.removeWhere((x) => x == c);
        break;
      }
    }
    if (!hasUnbeaten) {
      phase = GamePhase.attack;
    }
    return true;
  }

  bool get canPass => phase == GamePhase.attack && table.isNotEmpty && !hasUnbeaten;

  void pass() {
    discardCount += 2 * table.length;
    table.clear();
    _endTrick();
    playerAttacking = !playerAttacking;
  }

  bool get canTake => phase == GamePhase.defend && hasUnbeaten;

  void take() {
    for (var pair in table) {
      defenderHand.add(pair.attack);
      if (pair.defense != null) {
        defenderHand.add(pair.defense!);
      }
    }
    table.clear();
    _endTrick();
  }

  void _endTrick() {
    final List<CardData> currentAttacker = attackerHand;
    final List<CardData> currentDefender = defenderHand;

    while (currentAttacker.length < 6 && deck.isNotEmpty) {
      currentAttacker.add(deck.removeLast());
    }
    while (currentDefender.length < 6 && deck.isNotEmpty) {
      currentDefender.add(deck.removeLast());
    }

    if (deck.isEmpty && (playerHand.isEmpty || enemyHand.isEmpty)) {
      phase = GamePhase.gameOver;
      if (playerHand.isEmpty && enemyHand.isEmpty) {
        winner = 'draw';
      } else {
        // the player who got rid of their cards first wins;
        // the one still holding cards is the durak (loser)
        winner = playerHand.isEmpty ? 'player' : 'enemy';
      }
    } else {
      phase = GamePhase.attack;
    }
  }
}
