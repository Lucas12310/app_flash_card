import 'package:app_flash_card/pages/home/home.page.dart';
import 'package:app_flash_card/services/hive_service.dart';
import 'package:flutter/material.dart';
import '../../stores/deck_store.dart';
import '../../stores/card_store.dart';
import 'package:get_it/get_it.dart';

void setupLocator() {
  final deckStore = DeckStore();
  final cardStore = CardStore();
  
  GetIt.instance.registerSingleton<DeckStore>(deckStore);
  GetIt.instance.registerSingleton<CardStore>(cardStore);
  
  // Carregar decks e cartões assim que os stores são criados
  deckStore.loadDecks();
  cardStore.loadCards(''); // placeholder, será melhorado depois
}

void main() async {
  await HiveService.init();
  setupLocator(); //  Inicializa os stores GLOBALMENTE antes do runApp
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App FlashCard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      ),
      home: HomePage(),
    );
  }
}
