import 'package:flutter/material.dart';

class NoDecks extends StatelessWidget {
  const NoDecks({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // centro vertical
        crossAxisAlignment: CrossAxisAlignment.center, // centro horizontal
        children: [
          Image.asset(
            key: Key("image"),
            "assets/no_decks.png",
            width: 400,
            height: 300,
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(border: Border.all(color: Colors.black)),
            child: Center(child: Text("Adicionar deck")),
          ),
        ],
      ),
    );
  }
}
