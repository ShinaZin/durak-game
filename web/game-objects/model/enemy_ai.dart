import '../model.dart';

class EnemyAi {
  CardData? chooseAttack(GameState g) {
    if (g.phase != GamePhase.attack || g.phase == GamePhase.gameOver) {
      return null;
    }

    if (g.table.isNotEmpty && g.table.length >= g.attackLimit) {
      return null;
    }

    List<CardData> candidates;
    if (g.table.isEmpty) {
      candidates = g.enemyHand;
    } else {
      candidates = g.enemyHand.where((c) => g.tableRanks.contains(c.power)).toList();
    }

    if (candidates.isEmpty) {
      return null;
    }

    return candidates.reduce((a, b) {
      int scoreA = a.suit == g.trumpSuit ? 100 + a.power : a.power;
      int scoreB = b.suit == g.trumpSuit ? 100 + b.power : b.power;
      return scoreA < scoreB ? a : b;
    });
  }

  CardData? chooseDefense(GameState g, CardData attack) {
    final beaters = g.enemyHand.where((c) => c.beats(attack, g.trumpSuit)).toList();

    if (beaters.isEmpty) {
      return null;
    }

    return beaters.reduce((a, b) {
      int scoreA = a.suit == g.trumpSuit ? 100 + a.power : a.power;
      int scoreB = b.suit == g.trumpSuit ? 100 + b.power : b.power;
      return scoreA < scoreB ? a : b;
    });
  }
}
