import 'package:app_flash_card/colors.dart';
import 'package:flutter/material.dart';
import '../../stores/card_store.dart';
import 'package:get_it/get_it.dart';

class NewCard extends StatelessWidget {
  final String deckId;

  const NewCard({super.key, required this.deckId});

  @override
  Widget build(BuildContext context) {
    final cardStore = GetIt.instance.get<CardStore>();
    final questionController = TextEditingController();
    final answerController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Novo cartão",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12.0),
        child: Column(
          children: [
            SizedBox(height: 15),
            TextField(
              key: Key("inputPergunta"),
              controller: questionController,
              cursorColor: primaryColor,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Pergunta"),
                labelStyle: TextStyle(color: primaryColor),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                ),
              ),
            ),
            SizedBox(height: 45),
            TextField(
              key: Key("inputResposta"),
              controller: answerController,
              cursorColor: primaryColor,
              maxLines: 3,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Resposta",
                labelStyle: TextStyle(color: primaryColor),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: primaryColor),
                ),
              ),
            ),
            SizedBox(height: 45),
            Container(
              margin: EdgeInsets.all(10),
              child: TextButton(
                key: Key("addCardQuestion"),
                style: TextButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 45, vertical: 15),
                ),
                onPressed: () async {
                  if (questionController.text.isNotEmpty &&
                      answerController.text.isNotEmpty) {
                    await cardStore.addCard(
                      questionController.text,
                      answerController.text,
                      deckId,
                    );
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
