import 'dart:math';
import 'package:test/test.dart';
import '../web/game-objects/model.dart';
import '../web/game-objects/model/enemy_ai.dart';
import '../web/game-objects/common.dart';

GameState scenario() {
  final g = GameState(rng: Random(42));
  g.playerHand..clear();
  g.enemyHand..clear();
  g.deck..clear();
  g.table..clear();
  g.playerAttacking = true;
  g.phase = GamePhase.attack;
  return g;
}

void main() {
  group('Constructor Invariants', () {
    test('seeded Random results in consistent game state', () {
      final g1 = GameState(rng: Random(42));
      final g2 = GameState(rng: Random(42));
      expect(g1.playerHand, equals(g2.playerHand));
      expect(g1.enemyHand, equals(g2.enemyHand));
      expect(g1.deck, equals(g2.deck));
      expect(g1.trumpSuit, equals(g2.trumpSuit));
    });

    test('initial hands and deck sizes are correct', () {
      final g = GameState(rng: Random(42));
      expect(g.playerHand.length, equals(6));
      expect(g.enemyHand.length, equals(6));
      expect(g.deck.length, equals(24));
    });

    test('trumpSuit is deck.first.suit', () {
      final g = GameState(rng: Random(42));
      expect(g.trumpSuit, equals(g.deck.first.suit));
    });

    test('36 unique cards across hands and deck', () {
      final g = GameState(rng: Random(42));
      final allCards = [...g.playerHand, ...g.enemyHand, ...g.deck];
      final uniqueCards = <CardData>{};
      for (var c in allCards) {
        uniqueCards.add(c);
      }
      expect(uniqueCards.length, equals(36));
    });
  });

  group('CardData.beats', () {
    final trump = CardType.club;
    final nonTrump = CardType.heart;

    test('higher and lower same suit', () {
      final high = CardData(CardType.diamond, 10);
      final low = CardData(CardType.diamond, 5);
      expect(high.beats(low, trump), isTrue);
      expect(low.beats(high, trump), isFalse);
    });

    test('trump over non-trump', () {
      final trumpCard = CardData(CardType.club, 5);
      final nonTrumpCard = CardData(CardType.heart, 10);
      expect(trumpCard.beats(nonTrumpCard, trump), isTrue);
    });

    test('non-trump never beats trump', () {
      final nonTrumpCard = CardData(CardType.heart, 14);
      final trumpCard = CardData(CardType.club, 5);
      expect(nonTrumpCard.beats(trumpCard, trump), isFalse);
    });

    test('higher trump over lower trump', () {
      final highTrump = CardData(CardType.club, 10);
      final lowTrump = CardData(CardType.club, 5);
      expect(highTrump.beats(lowTrump, trump), isTrue);
      expect(lowTrump.beats(highTrump, trump), isFalse);
    });
  });

  group('attack()', () {
    test('valid attack move', () {
      final g = scenario();
      final card = CardData(CardType.heart, 9);
      g.playerHand.add(card);
      expect(g.attack(card), isTrue);
      expect(g.table.first.attack, equals(card));
      expect(g.phase, equals(GamePhase.defend));
    });

    test('card not in attacker hand returns false', () {
      final g = scenario();
      final card = CardData(CardType.club, 1);
      expect(g.attack(card), isFalse);
    });

    test('second attack with non-matching rank returns false', () {
      final g = scenario();
      final c1 = CardData(CardType.heart, 9);
      final c2 = CardData(CardType.heart, 10);
      g.playerHand..addAll([c1, c2]);
      g.enemyHand..addAll([CardData(CardType.heart, 11), CardData(CardType.heart, 6), CardData(CardType.heart, 7)]);
      g.attack(c1);
      g.defend(CardData(CardType.heart, 11)); // beat -> phase back to attack
      expect(g.attack(c2), isFalse); // rank 10 not on table
    });

    test('second attack with matching rank returns true', () {
      final g = scenario();
      final c1 = CardData(CardType.heart, 9);
      final c2 = CardData(CardType.spade, 9);
      g.playerHand..addAll([c1, c2]);
      g.enemyHand..addAll([CardData(CardType.heart, 11), CardData(CardType.heart, 6), CardData(CardType.heart, 7)]);
      g.attack(c1);
      g.defend(CardData(CardType.heart, 11));
      expect(g.attack(c2), isTrue); // rank 9 matches the table
    });
    test('attack with rank matching a DEFENSE card returns true', () {
      final g = scenario();
      final c1 = CardData(CardType.club, 6);
      final ace = CardData(CardType.spade, 14);
      g.playerHand..addAll([c1, ace]);
      g.enemyHand..addAll([CardData(CardType.club, 14), CardData(CardType.heart, 6), CardData(CardType.heart, 7)]);
      g.attack(c1);
      g.defend(CardData(CardType.club, 14)); // ace lands on the table as defense
      expect(g.tableRanks, containsAll([6, 14]));
      expect(g.attack(ace), isTrue); // standard rule: any rank on the table can be added
    });
  });

  group('attackLimit', () {
    test('defender with 2 cards and 2 beaten pairs: limit counts hand at trick start', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 10), CardData(CardType.heart, 9)]);
      g.table..addAll([
        TablePair(CardData(CardType.diamond, 5), CardData(CardType.diamond, 6)),
        TablePair(CardData(CardType.club, 8), CardData(CardType.club, 9))
      ]);

      final c = CardData(CardType.heart, 5); // matches table rank 5
      g.playerHand.add(c);

      // defender hand at trick start was 4 (2 now + 2 spent on defenses)
      expect(g.attackLimit, 4);
      expect(g.attack(c), isTrue);
    });

    test('unbeaten pairs cap: defender 2 cards, 2 unbeaten attacks', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 10), CardData(CardType.heart, 9)]);
      g.table..addAll([
        TablePair(CardData(CardType.diamond, 5)),
        TablePair(CardData(CardType.club, 8))
      ]);

      final c = CardData(CardType.heart, 5); // matches table rank 5
      g.playerHand.add(c);

      expect(g.attackLimit, 2);
      expect(g.attack(c), isFalse); // 2 unbeaten already saturate a 2-card defender
    });

    test('6-pair cap with fat defender hand', () {
      final g = scenario();
      g.enemyHand..addAll(List.generate(10, (i) => CardData(CardType.heart, i + 1)));
      for (var i = 0; i < 6; i++) {
        g.table.add(TablePair(CardData(CardType.diamond, i), CardData(CardType.diamond, i + 1)));
      }
      
      final c = CardData(CardType.club, 3); // matches a table rank
      g.playerHand.add(c);

      expect(g.attack(c), isFalse); // 6-pair cap
    });
  });

  group('defend()', () {
    test('valid beat attaches to FIRST unbeaten pair', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 10), CardData(CardType.heart, 9)]);
      g.table..addAll([
        TablePair(CardData(CardType.club, 2), CardData(CardType.club, 3)),
        TablePair(CardData(CardType.heart, 5), null)
      ]);
      
      final card = CardData(CardType.heart, 6);
      g.enemyHand.add(card);
      g.phase = GamePhase.defend;

      expect(g.defend(card), isTrue);
      expect(g.table[1].defense, equals(card));
      expect(g.enemyHand.contains(card), isFalse);
      
      if (!g.hasUnbeaten) {
        expect(g.phase, equals(GamePhase.attack));
      }
    });

    test('invalid defense returns false and state unchanged', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 5)]);
      g.table.add(TablePair(CardData(CardType.club, 10), null));
      g.phase = GamePhase.defend;

      expect(g.defend(g.enemyHand.first), isFalse);
      expect(g.table[0].defense, isNull);
    });
  });

  group('take()', () {
    test('defender receives every card from table', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 10), CardData(CardType.heart, 9)]);
      g.playerHand..addAll([CardData(CardType.diamond, 6), CardData(CardType.diamond, 7)]);
      g.table..addAll([
        TablePair(CardData(CardType.club, 2), CardData(CardType.club, 3)),
        TablePair(CardData(CardType.spade, 4), CardData(CardType.spade, 5))
      ]);
      
      g.take();
      
      expect(g.enemyHand.contains(CardData(CardType.club, 2)), isTrue);
      expect(g.enemyHand.contains(CardData(CardType.club, 3)), isTrue);
      expect(g.enemyHand.contains(CardData(CardType.spade, 4)), isTrue);
      expect(g.enemyHand.contains(CardData(CardType.spade, 5)), isTrue);
      expect(g.table.isEmpty, isTrue);
      expect(g.phase, equals(GamePhase.attack));
    });

    test('with empty deck no draw occurs', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 10), CardData(CardType.heart, 9)]);
      g.table.add(TablePair(CardData(CardType.club, 2), CardData(CardType.club, 3)));
      
      g.take();
      
      expect(g.playerHand.length, equals(0));
      expect(g.enemyHand.length, equals(4));
    });

    test('with stocked deck both sides refill toward 6', () {
      final g = scenario();
      g.playerHand..addAll(List.generate(5, (i) => CardData(CardType.heart, i)));
      g.enemyHand..addAll(List.generate(5, (i) => CardData(CardType.diamond, i)));
      g.deck..addAll(List.generate(24, (i) => CardData(CardType.club, i + 10)));
      
      g.table.add(TablePair(CardData(CardType.heart, 1), CardData(CardType.heart, 2)));
      
      g.take();
      
      expect(g.playerHand.length, equals(6));
      expect(g.enemyHand.length, equals(7));
    });
  });

  group('pass()', () {
    test('canPass logic', () {
      final g = scenario();
      g.table.add(TablePair(CardData(CardType.heart, 10), null));
      expect(g.canPass, isFalse);
      
      g.table[0].defense = CardData(CardType.heart, 11);
      expect(g.canPass, isTrue);
    });

    test('pass side effects', () {
      final g = scenario();
      g.deck..addAll(List.generate(24, (i) => CardData(CardType.club, i + 20)));
      
      g.table..addAll([
        TablePair(CardData(CardType.heart, 1), CardData(CardType.heart, 2)),
        TablePair(CardData(CardType.heart, 3), CardData(CardType.heart, 4)),
        TablePair(CardData(CardType.heart, 5), CardData(CardType.heart, 6))
      ]);
      
      g.pass();
      
      expect(g.discardCount, equals(6));
      expect(g.table.isEmpty, isTrue);
      expect(g.playerAttacking, isFalse);
      
      expect(g.playerHand.length, equals(6));
      expect(g.enemyHand.length, equals(6));
      // draw is from the END of the deck, old attacker first
      expect(g.playerHand.contains(CardData(CardType.club, 43)), isTrue);
      expect(g.enemyHand.contains(CardData(CardType.club, 37)), isTrue);
    });
  });

  group('Draw order', () {
    test('attacker refills first', () {
      final g = scenario();
      g.playerHand..addAll(List.generate(5, (i) => CardData(CardType.heart, i)));
      g.enemyHand..addAll(List.generate(5, (i) => CardData(CardType.diamond, i)));
      g.deck..addAll(List.generate(24, (i) => CardData(CardType.club, i + 10)));
      
      g.table.add(TablePair(CardData(CardType.heart, 1), CardData(CardType.heart, 2)));
      
      g.take();
      
      expect(g.playerHand.length, equals(6));
      expect(g.enemyHand.length, equals(7));
    });
  });

  group('Game over', () {
    test('player emptied hand first wins', () {
      final g = scenario();
      g.deck..clear();
      g.playerHand..clear();
      g.enemyHand..clear();
      g.enemyHand.add(CardData(CardType.heart, 9));

      g.take();

      expect(g.phase, equals(GamePhase.gameOver));
      expect(g.winner, equals('player')); // player out of cards = winner
    });

    test('enemy emptied hand first loses for the player', () {
      final g = scenario();
      g.deck..clear();
      g.enemyHand..clear();
      g.playerHand..clear();
      g.playerHand.add(CardData(CardType.heart, 9));

      g.take();

      expect(g.phase, equals(GamePhase.gameOver));
      expect(g.winner, equals('enemy')); // player still holds cards = durak
    });

    test('both hands empty results in draw', () {
      final g = scenario();
      g.deck..clear();
      g.playerHand..clear();
      g.enemyHand..clear();
      
      g.take();
      
      expect(g.phase, equals(GamePhase.gameOver));
      expect(g.winner, equals('draw'));
    });
  });

  group('EnemyAi', () {
    test('chooseAttack returns null when no rank match', () {
      final g = scenario();
      g.enemyHand..addAll([CardData(CardType.heart, 5), CardData(CardType.heart, 6)]);
      g.table.add(TablePair(CardData(CardType.diamond, 10), null));
      
      expect(EnemyAi().chooseAttack(g), isNull);
    });

    test('chooseAttack returns lowest non-trump', () {
      final g = scenario();
      g.enemyHand..addAll([
        CardData(CardType.spade, 10),
        CardData(CardType.heart, 8),
        CardData(CardType.heart, 5),
      ]);
      g.table.add(TablePair(CardData(CardType.diamond, 5), null));
      
      expect(EnemyAi().chooseAttack(g), equals(CardData(CardType.heart, 5)));
    });

    test('chooseDefense returns lowest non-trump beater', () {
      final g = scenario();
      // trump is club for Random(42); beaters must match attack suit or be trump
      g.enemyHand..addAll([
        CardData(CardType.diamond, 8),
        CardData(CardType.diamond, 5),
        CardData(CardType.club, 6), // trump beater, must NOT be preferred
      ]);

      final attack = CardData(CardType.diamond, 4);
      expect(EnemyAi().chooseDefense(g, attack), equals(CardData(CardType.diamond, 5)));
    });

    test('chooseDefense returns trump when it is the only beater', () {
      final g = scenario();
      g.enemyHand.add(CardData(CardType.club, 10));
      
      final attack = CardData(CardType.diamond, 9);
      expect(EnemyAi().chooseDefense(g, attack), equals(CardData(CardType.club, 10)));
    });

    test('chooseDefense returns null when nothing beats', () {
      final g = scenario();
      g.enemyHand.add(CardData(CardType.heart, 2));
      
      final attack = CardData(CardType.diamond, 10);
      expect(EnemyAi().chooseDefense(g, attack), isNull);
    });
  });
}
