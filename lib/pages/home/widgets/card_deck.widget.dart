import 'package:app_flash_card/colors.dart';
import 'package:app_flash_card/pages/deck/deck.page.dart';
import 'package:flutter/material.dart';
import '../../../models/deck_model.dart';

class CardDeck extends StatelessWidget {
  final DeckModel deck;

  const CardDeck({super.key, required this.deck});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => Deck(deckId: deck.id, deckTitle: deck.title),
          ),
        );
      },
      child: Column(
        children: [
          SizedBox(height: 16),
          Text(deck.title, style: TextStyle(fontSize: 28)),
          Text("${deck.cardCount} cartões", style: TextStyle(fontSize: 16)),
          SizedBox(height: 16),
          Divider(thickness: 3, color: primaryColor),
        ],
      ),
    );
  }
}
