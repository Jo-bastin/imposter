import 'dart:math';
import '../data/words.dart';
import 'player.dart';

class GameSession {
  final List<Player> players;
  final int imposterCount;
  final String secretWord;
  final List<int> imposterIndices;
  final int roundNumber;
  
  int currentPlayerIndex = 0;
  bool isRevealed = false;
  
  // Maps Voter Index to Voted Player Index
  final Map<int, int> votes = {};
  
  // Maps Player Index to Points earned in this round
  final Map<int, int> roundPoints = {};

  GameSession({
    required this.players,
    this.imposterCount = 1,
    this.roundNumber = 1,
  })  : secretWord = _getRandomWord(),
        imposterIndices = _generateImposterIndices(players.length, imposterCount);

  int get playerCount => players.length;

  static String _getRandomWord() {
    final allWords = WordData.getAllWords();
    return allWords[Random().nextInt(allWords.length)];
  }

  static List<int> _generateImposterIndices(int total, int imposters) {
    final indices = List.generate(total, (index) => index);
    indices.shuffle();
    return indices.take(imposters).toList();
  }

  bool isImposter(int index) => imposterIndices.contains(index);

  String getRoleText(int index) {
    return isImposter(index) ? 'IMPOSTER' : secretWord;
  }

  bool nextPlayer() {
    if (currentPlayerIndex < players.length - 1) {
      currentPlayerIndex++;
      isRevealed = false;
      return true;
    }
    return false;
  }

  void castVote(int voterIndex, int votedIndex) {
    votes[voterIndex] = votedIndex;
  }

  void calculateScores() {
    int crewmateCount = players.length - imposterCount;
    int correctVotes = 0;
    
    // Initialize round points
    for (int i = 0; i < players.length; i++) {
      roundPoints[i] = 0;
    }

    // Count how many non-imposters voted correctly
    for (int i = 0; i < players.length; i++) {
      if (!isImposter(i)) {
        if (votes.containsKey(i) && isImposter(votes[i]!)) {
          correctVotes++;
        }
      }
    }

    if (correctVotes == crewmateCount) {
      // Rule: All crewmates voted correctly
      // Crewmates get 2 points, Imposter gets 0 points.
      for (int i = 0; i < players.length; i++) {
        if (!isImposter(i)) {
          roundPoints[i] = 2;
          players[i].score += 2;
        }
      }
    } else if (correctVotes == 0) {
      // Rule: No one found the imposter
      // Imposter gets 2 points.
      for (int idx in imposterIndices) {
        roundPoints[idx] = 2;
        players[idx].score += 2;
      }
    } else {
      // Mixed results
      // 1. Crewmates who voted correctly get 1 point
      for (int i = 0; i < players.length; i++) {
        if (!isImposter(i) && votes.containsKey(i) && isImposter(votes[i]!)) {
          roundPoints[i] = 1;
          players[i].score += 1;
        }
      }
      
      // 2. If the imposter escaped some votes, they get 1 point.
      if (correctVotes < crewmateCount) {
        for (int idx in imposterIndices) {
          roundPoints[idx] = (roundPoints[idx] ?? 0) + 1;
          players[idx].score += 1;
        }
      }
    }
  }

  GameSession startNextRound() {
    return GameSession(
      players: players,
      imposterCount: imposterCount,
      roundNumber: roundNumber + 1,
    );
  }
}
