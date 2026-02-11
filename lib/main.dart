import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Devine Mo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final List<Map<String, String>> words = [
    {'word': 'CODE', 'hint': 'Ensèk ekri yon pwogram'},
    {'word': 'JAVA', 'hint': 'Langaj pwogramasyon popilè'},
    {'word': 'HTML', 'hint': 'Langaj pou kreye paj entènèt'},
    {'word': 'CSS', 'hint': 'Langaj pou style paj entènèt'},
    {'word': 'PYTHON', 'hint': 'Langaj pwogramasyon senp'},
    {'word': 'BUG', 'hint': 'Erè nan yon pwogram'},
    {'word': 'LOOP', 'hint': 'Repete yon enstriksyon'},
    {'word': 'ARRAY', 'hint': 'Koleksyon done'},
    {'word': 'CLASS', 'hint': 'Modèl pou kreye objè'},
    {'word': 'ALGO', 'hint': 'Seri etap pou rezoud yon pwoblèm'},
    {'word': 'BYTE', 'hint': 'Inite memwa enfòmatik'},
    {'word': 'CLOUD', 'hint': 'Sèvis entènèt ki estoke done'},
    {'word': 'DEBUG', 'hint': 'Korije erè nan yon pwogram'},
  ];

  late String selectedWord;
  late String hint;
  late List<bool> guessedLetters;
  int chances = 5;
  late Set<String> guessedCharacters;
  bool gameWon = false;
  bool gameLost = false;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    startNewGame();
  }

  void startNewGame() {
    // Chwazi yon mo o aza
    final selected = words[random.nextInt(words.length)];
    selectedWord = selected['word']!.toUpperCase();
    hint = selected['hint']!;
    
    // Inisyalize tout lèt yo kòm pa devine
    guessedLetters = List.filled(selectedWord.length, false);
    chances = 5;
    guessedCharacters = {};
    gameWon = false;
    gameLost = false;
  }

  void guessLetter(String letter) {
    if (guessedCharacters.contains(letter) || gameWon || gameLost) {
      return;
    }

    setState(() {
      guessedCharacters.add(letter);
      
      // Tcheke si lèt la nan mo a
      bool found = false;
      for (int i = 0; i < selectedWord.length; i++) {
        if (selectedWord[i] == letter) {
          guessedLetters[i] = true;
          found = true;
        }
      }
      
      if (!found) {
        chances--;
        if (chances == 0) {
          gameLost = true;
          // Montre tout lèt yo lè itilizatè a pèdi
          for (int i = 0; i < selectedWord.length; i++) {
            guessedLetters[i] = true;
          }
        }
      } else {
        // Tcheke si tout lèt yo devine
        gameWon = !guessedLetters.contains(false);
      }
    });
  }

  String getDisplayWord() {
    String display = '';
    for (int i = 0; i < selectedWord.length; i++) {
      if (guessedLetters[i]) {
        display += selectedWord[i];
      } else {
        display += '*';
      }
      if (i < selectedWord.length - 1) {
        display += ' ';
      }
    }
    return display;
  }

  void showGiveUpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Kite Jwèt la'),
          content: const Text('Èske ou sèten ou vle kite? Ou ap pèdi pati sa a.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Anile'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  gameLost = true;
                  // Montre tout lèt yo
                  for (int i = 0; i < selectedWord.length; i++) {
                    guessedLetters[i] = true;
                  }
                });
              },
              child: const Text('Kite', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Devine Mo'),
        backgroundColor: Colors.blue,
        actions: [
          // Bouton Kite
          IconButton(
            icon: const Icon(Icons.exit_to_app, color: Colors.white),
            onPressed: () => showGiveUpDialog(context),
            tooltip: 'Kite jwèt la',
          ),
          const SizedBox(width: 10),
          // Kontè chans yo
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              children: [
                const Icon(Icons.favorite, color: Colors.red),
                const SizedBox(width: 5),
                Text(
                  '$chances',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: gameWon || gameLost
          ? GameResultScreen(
              won: gameWon,
              word: selectedWord,
              onPlayAgain: () {
                setState(() {
                  startNewGame();
                });
              },
            )
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Endis mo a
                  Column(
                    children: [
                      const Text(
                        'Indis:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        hint,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  
                  // Mo kache a
                  Column(
                    children: [
                      Text(
                        getDisplayWord(),
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 10,
                          color: Colors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Mo a ${selectedWord.length} let${selectedWord.length > 1 ? ' ' : ''}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  
                  // Klavye vityèl
                  VirtualKeyboard(
                    onKeyPressed: guessLetter,
                    guessedCharacters: guessedCharacters,
                  ),
                ],
              ),
            ),
    );
  }
}

// Ekran rezilta (pa gen AppBar)
class GameResultScreen extends StatelessWidget {
  final bool won;
  final String word;
  final VoidCallback onPlayAgain;

  const GameResultScreen({
    super.key,
    required this.won,
    required this.word,
    required this.onPlayAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                won ? Icons.celebration : Icons.sentiment_dissatisfied,
                size: 100,
                color: won ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 30),
              Text(
                won ? 'BRAVO! 🎉' : 'PERDU! 😢',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: won ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                won ? 'Mo ou devine a se!' : 'Mo a te:',
                style: const TextStyle(fontSize: 20, color: Colors.grey),
              ),
              const SizedBox(height: 10),
              Text(
                word,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    ),
                    icon: const Icon(Icons.home, color: Colors.white),
                    label: const Text(
                      'Accueil',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton.icon(
                    onPressed: onPlayAgain,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    ),
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text(
                      'Rejouer',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Klavye vityèl QWERTY
class VirtualKeyboard extends StatelessWidget {
  final Function(String) onKeyPressed;
  final Set<String> guessedCharacters;

  const VirtualKeyboard({
    super.key,
    required this.onKeyPressed,
    required this.guessedCharacters,
  });

  final List<String> keyboardRows = const [
    'AZERTYUIOP',
    'QSDFGHJKLM',
    'WXCVBN',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: keyboardRows.map((row) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.split('').map((letter) {
              bool isGuessed = guessedCharacters.contains(letter);
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                child: KeyboardButton(
                  letter: letter,
                  isGuessed: isGuessed,
                  onPressed: () => onKeyPressed(letter),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}

// Bouton klavye
class KeyboardButton extends StatelessWidget {
  final String letter;
  final bool isGuessed;
  final VoidCallback onPressed;

  const KeyboardButton({
    super.key,
    required this.letter,
    required this.isGuessed,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isGuessed ? null : onPressed,
      child: Container(
        width: 35,
        height: 50,
        decoration: BoxDecoration(
          color: isGuessed ? Colors.grey[300] : Colors.blue[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isGuessed ? Colors.grey : Colors.blue,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            letter,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isGuessed ? Colors.grey : Colors.blue,
            ),
          ),
        ),
      ),
    );
  }
}