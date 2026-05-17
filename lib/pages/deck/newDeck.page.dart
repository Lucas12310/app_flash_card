import 'package:app_flash_card/colors.dart';
import 'package:flutter/material.dart';
import '../../stores/deck_store.dart';
import 'package:get_it/get_it.dart';

class NewDeck extends StatelessWidget {
  const NewDeck({super.key});

  @override
  Widget build(BuildContext context) {
    final deckStore = GetIt.instance.get<DeckStore>();
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Novo deck", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Qual é o título do seu novo deck?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 54),
            ),
            SizedBox(height: 15),
            TextField(
              key: Key("tituloDeck"),
              controller: controller,
              cursorColor: primaryColor,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Título do deck"),
                labelStyle: TextStyle(color: primaryColor),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              margin: EdgeInsets.all(10),
              child: TextButton(
                key: Key("btnAdicionarDeck"),
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 45, vertical: 8),
                ),
                onPressed: () async {
                  if (controller.text.isNotEmpty) {
                    await deckStore.addDeck(controller.text);
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  "Adicionar",
                  style: TextStyle(
                    color: secondaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
