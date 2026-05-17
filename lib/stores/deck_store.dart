import 'package:mobx/mobx.dart';
import '../repositories/deck_repository.dart';
import '../models/deck_model.dart';

part 'deck_store.g.dart';

class DeckStore = _DeckStore with _$DeckStore;

abstract class _DeckStore with Store {
  final DeckRepository _repository = DeckRepository();

  @observable
  List<DeckModel> decks = [];

  @action
  Future<void> loadDecks() async {
    decks = await _repository.getAllDecksWithCardCounts();
  }

  @action
  Future<void> addDeck(String title) async {
    final deck = DeckModel(title: title);
    await _repository.addDeck(deck);

    // Forçar atualização da lista criando uma nova instância
    decks = [...decks, deck];
  }
  
  @action
  Future<void> updateDeckCardCount(String deckId, int newCount) async {
    final updatedDecks = [...decks];
    final index = updatedDecks.indexWhere((deck) => deck.id == deckId);
    if (index != -1) {
      updatedDecks[index] = DeckModel(
        title: updatedDecks[index].title,
        id: updatedDecks[index].id,
        cardCount: newCount
      );
      decks = updatedDecks;
    }
  }
}