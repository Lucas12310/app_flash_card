import 'package:hive/hive.dart';
import 'dart:math' as math;

part 'deck_model.g.dart';

@HiveType(typeId: 0)
class DeckModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final int cardCount;

  DeckModel({required this.title, String? id, this.cardCount = 0}) : id = id ?? _generateId();
  
  static String _generateId() {
    final random = math.Random.secure();
    return DateTime.now().millisecondsSinceEpoch.toString() + 
           random.nextInt(1000).toString().padLeft(3, '0');
  }
}