import 'package:flutter/material.dart';
import '../models/game_session.dart';
import '../models/player.dart';
import 'role_reveal_screen.dart';

class SetupScreen extends StatefulWidget {
  final List<Player>? existingPlayers;
  final int currentRound;
  
  const SetupScreen({super.key, this.existingPlayers, this.currentRound = 1});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  late int _playerCount;
  late List<TextEditingController> _nameControllers;
  late List<int> _existingScores;

  @override
  void initState() {
    super.initState();
    _playerCount = widget.existingPlayers?.length ?? 3;
    
    // Initialize name controllers as a growable list
    _nameControllers = List.generate(
      _playerCount,
      (i) => TextEditingController(
        text: widget.existingPlayers != null ? widget.existingPlayers![i].name : 'Player ${i + 1}',
      ),
      growable: true,
    );
    
    // Initialize scores as a growable list
    if (widget.existingPlayers != null) {
      _existingScores = widget.existingPlayers!.map((p) => p.score).toList();
    } else {
      _existingScores = List<int>.filled(_playerCount, 0, growable: true);
    }
  }

  @override
  void dispose() {
    for (var controller in _nameControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _updatePlayerCount(int newCount) {
    if (newCount < 3 || newCount > 20) return;
    setState(() {
      if (newCount > _playerCount) {
        for (int i = _playerCount; i < newCount; i++) {
          _nameControllers.add(TextEditingController(text: 'Player ${i + 1}'));
          _existingScores.add(0);
        }
      } else {
        for (int i = _playerCount - 1; i >= newCount; i--) {
          _nameControllers[i].dispose();
          _nameControllers.removeAt(i);
          _existingScores.removeAt(i);
        }
      }
      _playerCount = newCount;
    });
  }

  void _deletePlayer(int index) {
    if (_playerCount <= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Minimum 3 players required!'), duration: Duration(seconds: 1)),
      );
      return;
    }
    setState(() {
      _nameControllers[index].dispose();
      _nameControllers.removeAt(index);
      _existingScores.removeAt(index);
      _playerCount--;
    });
  }

  void _clearScores() {
    setState(() {
      _existingScores = List<int>.filled(_playerCount, 0, growable: true);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All scores cleared!'), duration: Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GAME SETUP'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.orangeAccent),
            onPressed: _clearScores,
            tooltip: 'Clear Scores',
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    widget.existingPlayers != null ? 'ROUND ${widget.currentRound}' : 'How many players?',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, size: 40, color: Colors.deepPurpleAccent),
                      onPressed: () => _updatePlayerCount(_playerCount - 1),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        '$_playerCount',
                        style: const TextStyle(
                          fontSize: 48, 
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, size: 40, color: Colors.deepPurpleAccent),
                      onPressed: () => _updatePlayerCount(_playerCount + 1),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Enter Player Names:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _playerCount,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: TextField(
                          controller: _nameControllers[index],
                          decoration: InputDecoration(
                            labelText: 'Player ${index + 1}',
                            suffixText: 'Score: ${_existingScores[index]}',
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: const Icon(Icons.person, color: Colors.deepPurpleAccent),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                              onPressed: () => _deletePlayer(index),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Center(
                    child: Text(
                      'There will be 1 Imposter',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      List<Player> players = List.generate(
                        _playerCount,
                        (i) => Player(
                          id: i, 
                          name: _nameControllers[i].text.isEmpty ? 'Player ${i + 1}' : _nameControllers[i].text,
                          score: _existingScores[i],
                        ),
                      );

                      final session = GameSession(
                        players: players,
                        imposterCount: 1,
                        roundNumber: widget.existingPlayers != null ? widget.currentRound : 1,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RoleRevealScreen(session: session),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'START GAME',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
