import 'package:app_flash_card/colors.dart';
import 'package:app_flash_card/pages/card/newCard.page.dart';
import 'package:app_flash_card/pages/quiz/quiz.page.dart';
import 'package:flutter/material.dart';
import '../../stores/card_store.dart';
import 'package:get_it/get_it.dart';

class Deck extends StatefulWidget {
  final String deckId;
  final String deckTitle;

  const Deck({super.key, required this.deckId, required this.deckTitle});

  @override
  State<Deck> createState() => _DeckState();
}

class _DeckState extends State<Deck> {
  late CardStore _cardStore;
  int _cardCount = 0;

  @override
  void initState() {
    super.initState();
    _cardStore = GetIt.instance.get<CardStore>();
    _loadCardCount();
  }

  Future<void> _loadCardCount() async {
    await _cardStore.loadCards(widget.deckId);
    setState(() {
      _cardCount = _cardStore.cards.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          key: Key("btnvoltar"),
          color: Colors.white,
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        title: Text(widget.deckTitle, style: TextStyle(color: Colors.white)),
      ),
      body: Align(
        alignment: AlignmentGeometry.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(widget.deckTitle, style: TextStyle(fontSize: 56)),
            Text("$_cardCount cartões", style: TextStyle(fontSize: 24)),
            SizedBox(height: 100),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
              ),
              margin: EdgeInsets.all(8),
              child: TextButton(
                key: Key("addCard"),
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 60, vertical: 16),
                ),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => NewCard(deckId: widget.deckId),
                  ),
                ),
                child: Text("Add Cartão", style: TextStyle(fontSize: 24)),
              ),
            ),
            Container(
              margin: EdgeInsets.all(8),
              child: TextButton(
                key: Key("startQuiz"),
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 60, vertical: 16),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizPage(deckTitle: widget.deckTitle),
                  ),
                ),
                child: Text(
                  "Iniciar Quiz",
                  style: TextStyle(color: secondaryColor, fontSize: 24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
