import 'package:hive_flutter/hive_flutter.dart';
import '../models/deck_model.dart';
import '../models/card_model.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(DeckModelAdapter());
    Hive.registerAdapter(CardModelAdapter());

    // Open boxes
    await Hive.openBox('decks');
    await Hive.openBox('cards');
  }
}
