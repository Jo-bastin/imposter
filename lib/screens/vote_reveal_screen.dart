import 'package:flutter/material.dart';
import '../models/game_session.dart';
import 'scoreboard_screen.dart';

class VoteRevealScreen extends StatelessWidget {
  final GameSession session;

  const VoteRevealScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    // Count votes for each player
    final Map<int, int> voteCounts = {};
    for (int i = 0; i < session.players.length; i++) {
      voteCounts[i] = 0;
    }
    
    session.votes.forEach((voterIdx, votedIdx) {
      voteCounts[votedIdx] = (voteCounts[votedIdx] ?? 0) + 1;
    });

    // Filter to only include players who received at least one vote
    final playersWithVotes = <int>[];
    for (int i = 0; i < session.players.length; i++) {
      if ((voteCounts[i] ?? 0) > 0) {
        playersWithVotes.add(i);
      }
    }

    // Find the player(s) with the most votes
    int maxVotes = voteCounts.values.isNotEmpty ? voteCounts.values.reduce((a, b) => a > b ? a : b) : 0;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const Text(
                  'VOTING RESULTS',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 2),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: playersWithVotes.isEmpty
                      ? const Center(
                          child: Text(
                            'No votes were cast!',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: playersWithVotes.length,
                          itemBuilder: (context, listIndex) {
                            final playerIndex = playersWithVotes[listIndex];
                            final player = session.players[playerIndex];
                            final votesReceived = voteCounts[playerIndex] ?? 0;
                            final isMostVoted = votesReceived == maxVotes && maxVotes > 0;
                            
                            final votersForThisPlayer = session.votes.entries
                                .where((entry) => entry.value == playerIndex)
                                .map((entry) => session.players[entry.key].name)
                                .toList();

                            return Card(
                              color: isMostVoted ? Colors.deepPurpleAccent.withOpacity(0.3) : Colors.white.withOpacity(0.05),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                                side: isMostVoted ? const BorderSide(color: Colors.white, width: 1) : BorderSide.none,
                              ),
                              margin: const EdgeInsets.only(bottom: 16),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          player.name,
                                          style: TextStyle(
                                            fontSize: 20, 
                                            fontWeight: FontWeight.bold,
                                            color: isMostVoted ? Colors.white : Colors.white70,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: isMostVoted ? Colors.white : Colors.white10,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            '$votesReceived ${votesReceived == 1 ? 'Vote' : 'Votes'}',
                                            style: TextStyle(
                                              color: isMostVoted ? Colors.deepPurple : Colors.white70,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (votersForThisPlayer.isNotEmpty) ...[
                                      const SizedBox(height: 8),
                                      Text(
                                        'Voted by: ${votersForThisPlayer.join(", ")}',
                                        style: const TextStyle(fontSize: 14, color: Colors.grey, fontStyle: FontStyle.italic),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ScoreboardScreen(session: session),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'CONTINUE TO SCOREBOARD',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
