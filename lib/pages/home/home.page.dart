import 'package:app_flash_card/colors.dart';
import 'package:app_flash_card/pages/deck/newDeck.page.dart';
import 'package:app_flash_card/pages/home/widgets/card_deck.widget.dart';
import 'package:app_flash_card/pages/home/widgets/no_decks.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../stores/deck_store.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final deckStore = GetIt.instance.get<DeckStore>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: primaryColor,
        title: Text("Decks", style: TextStyle(color: Colors.white)),
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: Observer(
                builder: (context) {
                  if (deckStore.decks.isEmpty) {
                    return NoDecks();
                  }
                  return ListView.builder(
                    itemCount: deckStore.decks.length,
                    itemBuilder: (context, index) {
                      final deck = deckStore.decks[index];
                      return CardDeck(deck: deck);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        key: Key("btnOutlineAdicionar"),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NewDeck()),
          );
        },
        backgroundColor: primaryColor,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        label: Padding(
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Text("Adicionar", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
