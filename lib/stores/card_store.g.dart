// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CardStore on _CardStore, Store {
  late final _$cardsAtom = Atom(name: '_CardStore.cards', context: context);

  @override
  List<CardModel> get cards {
    _$cardsAtom.reportRead();
    return super.cards;
  }

  @override
  set cards(List<CardModel> value) {
    _$cardsAtom.reportWrite(value, super.cards, () {
      super.cards = value;
    });
  }

  late final _$loadCardsAsyncAction =
      AsyncAction('_CardStore.loadCards', context: context);

  @override
  Future<void> loadCards(String deckId) {
    return _$loadCardsAsyncAction.run(() => super.loadCards(deckId));
  }

  late final _$addCardAsyncAction =
      AsyncAction('_CardStore.addCard', context: context);

  @override
  Future<void> addCard(String question, String answer, String deckId) {
    return _$addCardAsyncAction
        .run(() => super.addCard(question, answer, deckId));
  }

  @override
  String toString() {
    return '''
cards: ${cards}
    ''';
  }
}
