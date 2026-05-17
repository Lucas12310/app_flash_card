import 'package:hive/hive.dart';
import '../models/deck_model.dart';
import '../repositories/card_repository.dart';

class DeckRepository {
  final CardRepository _cardRepository = CardRepository();

  Future<void> addDeck(DeckModel deck) async {
    final box = await Hive.openBox('decks');
    await box.add(deck);
  }

  Future<List<DeckModel>> getAllDecks() async {
    final box = await Hive.openBox('decks');
    final decks = box.values.map((e) => e as DeckModel).toList();
    return decks;
  }
  
  Future<DeckModel?> getDeckById(String id) async {
    final box = await Hive.openBox('decks');
    final deck = box.values
        .map((e) => e as DeckModel)
        .where((deck) => deck.id == id)
        .firstOrNull;
    return deck;
  }
  
  Future<List<DeckModel>> getAllDecksWithCardCounts() async {
    final decks = await getAllDecks();
    final decksWithCounts = <DeckModel>[];
    
    for (final deck in decks) {
      final cards = await _cardRepository.getCardsByDeck(deck.id);
      decksWithCounts.add(
        DeckModel(
          title: deck.title, 
          id: deck.id, 
          cardCount: cards.length
        )
      );
    }
    
    return decksWithCounts;
  }
}