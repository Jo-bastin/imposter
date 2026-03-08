import 'package:flutter/material.dart';
import '../models/game_session.dart';
import 'vote_reveal_screen.dart';

class VotingScreen extends StatefulWidget {
  final GameSession session;
  final int voterIndex;

  const VotingScreen({super.key, required this.session, this.voterIndex = 0});

  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {
  int? _selectedPlayerIndex;
  bool _isRevealed = false;

  void _submitVote() {
    if (_selectedPlayerIndex != null) {
      widget.session.castVote(widget.voterIndex, _selectedPlayerIndex!);
      
      if (widget.voterIndex < widget.session.players.length - 1) {
        // Next voter
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => VotingScreen(
              session: widget.session,
              voterIndex: widget.voterIndex + 1,
            ),
          ),
        );
      } else {
        // Last voter done, calculate results and go to reveal screen
        widget.session.calculateScores();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => VoteRevealScreen(session: widget.session),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Filter out the current voter from the list of candidates
    final candidates = widget.session.players.where((p) => p.id != widget.session.players[widget.voterIndex].id).toList();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Color(0xFF1a1a2e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
            child: Column(
              children: [
                Text(
                  '${widget.session.players[widget.voterIndex].name}\'S TURN',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'WHO DO YOU THINK IS THE IMPOSTER?',
                  style: TextStyle(color: Colors.grey),
                ),
                const Spacer(),
                if (!_isRevealed)
                  GestureDetector(
                    onTap: () => setState(() => _isRevealed = true),
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.deepPurpleAccent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.lock, size: 48),
                          SizedBox(height: 16),
                          Text('TAP TO VOTE PRIVATELY'),
                        ],
                      ),
                    ),
                  )
                else
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 2.5,
                      ),
                      itemCount: candidates.length,
                      itemBuilder: (context, index) {
                        final candidate = candidates[index];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPlayerIndex = candidate.id;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: _selectedPlayerIndex == candidate.id 
                                  ? Colors.deepPurpleAccent 
                                  : Colors.white10,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: _selectedPlayerIndex == candidate.id ? Colors.white : Colors.transparent,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                candidate.name,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                const Spacer(),
                if (_isRevealed)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _selectedPlayerIndex != null ? _submitVote : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        widget.voterIndex < widget.session.players.length - 1
                            ? 'NEXT VOTER'
                            : 'REVEAL VOTES',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
