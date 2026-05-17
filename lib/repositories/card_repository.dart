import 'package:hive/hive.dart';
import '../models/card_model.dart';
import '../stores/deck_store.dart';
import 'package:get_it/get_it.dart';
import '../models/deck_model.dart';

class CardRepository {
  Future<void> addCard(CardModel card) async {
    final box = await Hive.openBox('cards');
    await box.add(card);
    
    // Atualizar contagem de cartões no deck correspondente
    final deckStore = GetIt.instance.get<DeckStore>();
    final deck = deckStore.decks.firstWhere((d) => d.id == card.deckId, orElse: () => DeckModel(title: '', id: card.deckId, cardCount: 0));
    deckStore.updateDeckCardCount(card.deckId, deck.cardCount + 1);
  }

  Future<List<CardModel>> getCardsByDeck(String deckId) async {
    final box = await Hive.openBox('cards');
    final cards = box.values
        .map((e) => e as CardModel)
        .where((card) => card.deckId == deckId)
        .toList();
    return cards;
  }
  
  Future<List<CardModel>> getCardsByDeckTitle(String deckTitle) async {
    final box = await Hive.openBox('cards');
    final cards = box.values
        .map((e) => e as CardModel)
        .where((card) => card.deckId == deckTitle)
        .toList();
    return cards;
  }
}

