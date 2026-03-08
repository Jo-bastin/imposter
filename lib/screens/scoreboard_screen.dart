import 'package:flutter/material.dart';
import '../models/game_session.dart';
import 'role_reveal_screen.dart';
import 'setup_screen.dart';

class ScoreboardScreen extends StatelessWidget {
  final GameSession session;

  const ScoreboardScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    // Sort players by total score for display
    final sortedPlayers = [...session.players]..sort((a, b) => b.score.compareTo(a.score));
    
    String impostersNames = session.imposterIndices
        .map((idx) => session.players[idx].name)
        .join(', ');

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ROUND ${session.roundNumber} RESULTS',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 2),
                    ),
                    IconButton(
                      icon: const Icon(Icons.group_add, color: Colors.deepPurpleAccent),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SetupScreen(
                              existingPlayers: session.players,
                              currentRound: session.roundNumber + 1,
                            ),
                          ),
                        );
                      },
                      tooltip: 'Edit Players',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  color: Colors.white.withOpacity(0.05),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Text('Word: ${session.secretWord}', 
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.greenAccent)),
                        const SizedBox(height: 4),
                        Text('Imposter: $impostersNames',
                          style: const TextStyle(fontSize: 16, color: Colors.greenAccent)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    children: [
                      Expanded(flex: 2, child: Text('PLAYER', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
                      Expanded(flex: 2, child: Text('VOTED', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
                      Expanded(flex: 1, child: Text('RD', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
                      Expanded(flex: 1, child: Text('TOTAL', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
                    ],
                  ),
                ),
                const Divider(color: Colors.white24),
                Expanded(
                  child: ListView.builder(
                    itemCount: sortedPlayers.length,
                    itemBuilder: (context, index) {
                      final player = sortedPlayers[index];
                      final playerIndexInSession = session.players.indexOf(player);
                      final isImposter = session.isImposter(playerIndexInSession);
                      
                      // Who this player voted for
                      String votedName = "-";
                      Color votedColor = Colors.white.withOpacity(0.6);
                      
                      if (session.votes.containsKey(playerIndexInSession)) {
                        int votedIndex = session.votes[playerIndexInSession]!;
                        votedName = session.players[votedIndex].name;
                        
                        // Check if they voted for an imposter
                        bool isVotedImposter = session.isImposter(votedIndex);
                        votedColor = isVotedImposter ? Colors.greenAccent : Colors.redAccent;
                      }
                      
                      // Points earned this round
                      int rdPoints = session.roundPoints[playerIndexInSession] ?? 0;

                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2, 
                              child: Text(
                                player.name, 
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isImposter ? Colors.greenAccent : Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 2, 
                              child: Text(
                                votedName, 
                                style: TextStyle(color: votedColor, fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Expanded(
                              flex: 1, 
                              child: Text(
                                rdPoints > 0 ? '+$rdPoints' : '$rdPoints', 
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: rdPoints > 0 ? Colors.greenAccent : Colors.grey,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1, 
                              child: Text(
                                '${player.score}', 
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white54),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('EXIT', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final nextSession = session.startNextRound();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RoleRevealScreen(session: nextSession),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurpleAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('NEXT ROUND'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
