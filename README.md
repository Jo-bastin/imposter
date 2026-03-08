# Imposter Word Game

A modern, high-performance offline social deduction party game architected with Flutter and Dart. 

Designed for "pass-and-play" gameplay, this application allows a group to identify the secret imposter among them using a single device.

---

## 🎮 Game Overview

The **Imposter Word Game** is a social deduction experience where players must describe a secret word without giving it away to the "Imposter" who doesn't know the word. The crewmates must identify the imposter through discussion and voting, while the imposter must blend in and deceive the group.

### 🚀 Features
- **Offline Gameplay**: No internet connection required.
- **Pass-and-Play Mechanic**: Secure role reveal and private voting systems.
- **Dynamic Setup**: Add, remove, and name up to 20 players.
- **Persistent Scoreboard**: Tracks round-by-round points and voting history.
- **Modern UI**: Polished Material 3 dark theme with fluid animations.

### 📜 How to Play
1. **Setup**: Enter player names and start the session.
2. **Role Reveal**: Players take turns privately tapping the card to see their role (Crewmate or Imposter).
3. **Discussion**: Describe the word carefully!
4. **Voting**: Pass the device to cast private votes for the suspect.
5. **Results**: View the voting tally and updated scoreboard.

### 🏆 Scoring Rules
- **+2 Points for Crewmates**: If everyone correctly identifies the Imposter.
- **+2 Points for Imposter**: If no one identifies them.
- **+1 Point for Individuals**: If a player correctly votes for the Imposter (when the group is divided).
- **+1 Point for Imposter**: If they managed to trick at least one player.

---

## 🏗️ Technical Architecture

The application follows a clean, modular architecture separating concerns into data, models, and presentation layers.

### Directory Structure
- `lib/data/`: Static word datasets and category mappings.
- `lib/models/`: Core business logic and state objects (`GameSession`, `Player`).
- `lib/screens/`: Presentation layer consisting of modular UI components.

## 💻 Technical Implementation Details

### 1. State Management
The app utilizes Flutter's internal `StatefulWidget` lifecycle management combined with object passing for session-persistent data. 
- **Session Continuity**: A `GameSession` object is instantiated at the start and passed through the navigation stack, ensuring game state is maintained across multiple screens.
- **Persistent Data**: The `Player` model acts as a long-lived entity, allowing scores to persist even when a new `GameSession` is generated for subsequent rounds.

### 2. Core Game Logic (`GameSession`)
- **Role Assignment**: Uses the `Random` class to shuffle player indices and select the Imposter, achieving $O(1)$ lookup for role verification.
- **Scoring Algorithm**: Logical branching handles complex scoring scenarios:
    - **Uniform Catch**: $\forall$ crewmates, if vote = imposter_index $\implies$ score += 2.
    - **Stealth Victory**: If 0 votes for imposter $\implies$ imposter_score += 2.
    - **Partial Detection**: Awards fractional points (+1) to the imposter for evasion and correct voters for accuracy.

### 3. Data Structures
- **Vote Mapping**: `Map<int, int>` stores voter indices mapped to target indices, preventing data collision.
- **Round Statistics**: `Map<int, int> roundPoints` provides a snapshot of the current round's performance without mutating the total score until the round terminates.

### 4. UI/UX & Asset Pipeline
- **Theme**: Custom `ThemeData` implementation using Material 3 with `LinearGradient` decorations.
- **Asset Generation**: Integrated `flutter_launcher_icons` for automated generation of platform-specific mipmap resources.
- **Responsive Layouts**: Utilizes `GridView.builder` and `ListView.builder` for dynamic player counts (3-20).

## 🛠️ Tech Stack
- **Framework**: Flutter ^3.11.1
- **Language**: Dart
- **Design**: Material 3 (M3)
- **Persistence**: In-memory (Session-based)

---

**Lead Engineer: Jobastin Rajith Ambookkan**
