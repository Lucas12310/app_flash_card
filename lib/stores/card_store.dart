import 'package:mobx/mobx.dart';
import '../repositories/card_repository.dart';
import '../models/card_model.dart';

part 'card_store.g.dart';

class CardStore = _CardStore with _$CardStore;

abstract class _CardStore with Store {
  final CardRepository _repository = CardRepository();

  @observable
  List<CardModel> cards = [];

  @action
  Future<void> loadCards(String deckId) async {
    cards = await _repository.getCardsByDeck(deckId);
  }

  @action
  Future<void> addCard(String question, String answer, String deckId) async {
    final card = CardModel(question: question, answer: answer, deckId: deckId);
    await _repository.addCard(card);
    cards.add(card);
  }
}