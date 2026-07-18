import 'package:flutter/material.dart';

import '../../data/models/flashcard_model.dart';

class StudyScreen extends StatefulWidget {
  final List<FlashcardModel> cards;
  final int initialIndex;

  const StudyScreen({
    super.key,
    required this.cards,
    required this.initialIndex,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late int index;
  bool showAnswer = false;

  @override
  void initState() {
    super.initState();
    index = widget.initialIndex;
  }

  void nextCard() {
    if (index < widget.cards.length - 1) {
      setState(() {
        index++;
        showAnswer = false;
      });
    }
  }

  void previousCard() {
    if (index > 0) {
      setState(() {
        index--;
        showAnswer = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.cards[index];

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),

      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: Text(
          "Card ${index + 1}/${widget.cards.length}",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: (index + 1) / widget.cards.length,
                minHeight: 8,
                backgroundColor: Colors.grey.shade300,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(.15),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Icon(
                        showAnswer
                            ? Icons.lightbulb
                            : Icons.help_outline,
                        size: 70,
                        color: Colors.deepPurple,
                      ),

                      const SizedBox(height: 30),

                      Text(
                        showAnswer
                            ? card.answer
                            : card.question,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    showAnswer = !showAnswer;
                  });
                },
                child: Text(
                  showAnswer
                      ? "Show Question"
                      : "Show Answer",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: index == 0 ? null : previousCard,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Previous"),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: index == widget.cards.length - 1
                        ? null
                        : nextCard,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text("Next"),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}