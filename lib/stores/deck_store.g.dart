// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DeckStore on _DeckStore, Store {
  late final _$decksAtom = Atom(name: '_DeckStore.decks', context: context);

  @override
  List<DeckModel> get decks {
    _$decksAtom.reportRead();
    return super.decks;
  }

  @override
  set decks(List<DeckModel> value) {
    _$decksAtom.reportWrite(value, super.decks, () {
      super.decks = value;
    });
  }

  late final _$loadDecksAsyncAction =
      AsyncAction('_DeckStore.loadDecks', context: context);

  @override
  Future<void> loadDecks() {
    return _$loadDecksAsyncAction.run(() => super.loadDecks());
  }

  late final _$addDeckAsyncAction =
      AsyncAction('_DeckStore.addDeck', context: context);

  @override
  Future<void> addDeck(String title) {
    return _$addDeckAsyncAction.run(() => super.addDeck(title));
  }

  late final _$updateDeckCardCountAsyncAction =
      AsyncAction('_DeckStore.updateDeckCardCount', context: context);

  @override
  Future<void> updateDeckCardCount(String deckId, int newCount) {
    return _$updateDeckCardCountAsyncAction
        .run(() => super.updateDeckCardCount(deckId, newCount));
  }

  @override
  String toString() {
    return '''
decks: ${decks}
    ''';
  }
}
