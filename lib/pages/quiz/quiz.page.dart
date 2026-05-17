import 'package:app_flash_card/pages/quiz/quiz_result_page.dart';
import 'package:flutter/material.dart';
import '../../stores/card_store.dart';
import '../../models/card_model.dart';
import '../../stores/deck_store.dart';
import 'package:get_it/get_it.dart';

class QuizPage extends StatefulWidget {
  final String deckTitle;

  const QuizPage({super.key, required this.deckTitle});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final CardStore _cardStore = GetIt.instance.get<CardStore>();
  final DeckStore _deckStore = GetIt.instance.get<DeckStore>();

  List<CardModel> _cards = [];
  int _currentIndex = 0;
  bool _showAnswer = false;
  int _correctAnswers = 0;
  int _incorrectAnswers = 0;

  @override
  void initState() {
    super.initState();
    _cards = _cardStore.cards;

    if (_cards.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pop(context);
      });
    }
  }

  void _nextCard() {
    if (_currentIndex < _cards.length - 1) {
      setState(() {
        _currentIndex++;
        _showAnswer = false;
      });
    } else {
      _showResult();
    }
  }

  void _showResult() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => QuizResultPage(points: _correctAnswers),
      ),
    );
  }

  void _onAnswer(bool isCorrect) {
    if (isCorrect) {
      _correctAnswers++;
    } else {
      _incorrectAnswers++;
    }

    _nextCard();
  }

  @override
  Widget build(BuildContext context) {
    if (_cards.isEmpty || _currentIndex >= _cards.length) {
      return const Scaffold(
        body: Center(child: Text('Nenhum cartão disponível')),
      );
    }

    final currentCard = _cards[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          'Quiz: ${widget.deckTitle}',
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            // CONTADOR
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${_currentIndex + 1}/${_cards.length}',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // ESPAÇO
            const Spacer(),

            // PERGUNTA
            Text(
              currentCard.question,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.w400,
                height: 1.2,
              ),
            ),

            const SizedBox(height: 40),

            // VISUALIZAR RESPOSTA
            GestureDetector(
              onTap: () {
                setState(() {
                  _showAnswer = !_showAnswer;
                });
              },
              child: const Text(
                'Visualizar resposta',
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            // RESPOSTA
            if (_showAnswer)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  currentCard.answer,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20),
                ),
              ),

            const Spacer(),

            // BOTÃO ACERTEI
            SizedBox(
              width: 180,
              height: 48,
              child: ElevatedButton(
                key: Key("btnAcertei"),
                onPressed: () => _onAnswer(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  'Acertei :)',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // BOTÃO ERREI
            SizedBox(
              width: 180,
              height: 48,
              child: ElevatedButton(
                key: Key("btnErrei"),
                onPressed: () => _onAnswer(false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text(
                  'Errei :(',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
