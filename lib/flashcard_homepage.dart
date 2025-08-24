import 'package:flashcard/flashcard_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FlashcardHomepage extends StatefulWidget {
  const FlashcardHomepage({super.key});

  @override
  State<FlashcardHomepage> createState() => _FlashcardHomepageState();
}

class _FlashcardHomepageState extends State<FlashcardHomepage> {
  final List<Flashcard> _flashcards = [
    Flashcard(question: "What is Flutter?", answer: "A UI toolkit by Google."),
    Flashcard(question: "What language does Flutter use?", answer: "Dart."),
  ];
  int _currentIndex = 0;
  bool _showAnswer = false;

  void _nextCard() {
    setState(() {
      _showAnswer = false;
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
    });
  }

  void _prevCard() {
    setState(() {
      _showAnswer = false;
      _currentIndex =
          (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
    });
  }

  void _addOrEditCard({Flashcard? card, int? index}) {
    final questionController = TextEditingController(
      text: card?.question ?? "",
    );
    final answerController = TextEditingController(text: card?.answer ?? "");

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.blue.shade50,
        title: Text(
          card == null ? "Add Flashcard" : "Edit Flashcard",
          style: GoogleFonts.oxanium(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: InputDecoration(
                labelText: "Question",
                labelStyle: GoogleFonts.oxanium(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            TextField(
              controller: answerController,
              decoration: InputDecoration(
                labelText: "Answer",
                labelStyle: GoogleFonts.oxanium(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            onPressed: () {
              setState(() {
                if (card == null) {
                  _flashcards.add(
                    Flashcard(
                      question: questionController.text,
                      answer: answerController.text,
                    ),
                  );
                } else if (index != null) {
                  _flashcards[index] = Flashcard(
                    question: questionController.text,
                    answer: answerController.text,
                  );
                }
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _deleteCard(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.blue.shade50,
          title: Text(
            "Delete Flashcard",
            style: GoogleFonts.oxanium(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          content: Text(
            "Are you sure you want to delete this flashcard?",
            style: GoogleFonts.oxanium(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
          ),
          actions: [
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.white),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.white),
              ),
              onPressed: () {
                setState(() {
                  _flashcards.removeAt(index);
                  if (_flashcards.isEmpty) {
                    _currentIndex = 0;
                    _showAnswer = false;
                  } else {
                    _currentIndex = _currentIndex % _flashcards.length;
                  }
                });
                Navigator.pop(context);
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentCard = _flashcards.isNotEmpty
        ? _flashcards[_currentIndex]
        : null;
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Flashcard Quiz App",
          style: GoogleFonts.oxanium(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: Theme.of(context).colorScheme.primary),
            onPressed: () => _addOrEditCard(),
          ),
          if (currentCard != null) ...[
            IconButton(
              icon: Icon(
                Icons.edit,
                color: Theme.of(context).colorScheme.primary,
              ),
              onPressed: () =>
                  _addOrEditCard(card: currentCard, index: _currentIndex),
            ),
            IconButton(
              icon: Icon(
                Icons.delete,
                color: Theme.of(context).colorScheme.primary,
              ),
              onPressed: () => _deleteCard(_currentIndex),
            ),
          ],
        ],
      ),
      body: Center(
        child: _flashcards.isEmpty
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.auto_stories,
                    size: 100,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  Text(
                    "No flashcards yet. \nAdd one using the + button.",
                    style: GoogleFonts.oxanium(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              )
            : Card(
                elevation: 5,
                color: Colors.white,
                shadowColor: Colors.grey,
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _showAnswer
                            ? currentCard!.answer
                            : currentCard!.question,
                        style: GoogleFonts.oxanium(fontSize: 20),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            Colors.white,
                          ),
                        ),
                        onPressed: () =>
                            setState(() => _showAnswer = !_showAnswer),
                        child: Text(
                          _showAnswer ? "Show Question" : "Show Answer",
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                Colors.white,
                              ),
                            ),
                            onPressed: _prevCard,
                            child: const Text("Previous"),
                          ),
                          ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                Colors.white,
                              ),
                            ),
                            onPressed: _nextCard,
                            child: const Text("Next"),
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
