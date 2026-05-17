import 'package:hive/hive.dart';

part 'card_model.g.dart';

@HiveType(typeId: 1)
class CardModel {
  @HiveField(0)
  final String question;

  @HiveField(1)
  final String answer;

  @HiveField(2)
  final String deckId; // Novo campo: identificador do deck ao qual pertence

  CardModel({
    required this.question,
    required this.answer,
    required this.deckId,
  });
}