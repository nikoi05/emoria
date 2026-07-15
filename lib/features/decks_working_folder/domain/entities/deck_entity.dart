enum AlgoType {
  sm2, // main algorithm to focus on
  fsrs // highly advance algorithm
}

class DeckEntity {
   final String id;
  final String userId;
  final String name;
  final String? description;
  final String? coverImagePath;
  final String? parentDeckId;
  final AlgoType algorithmType;
  final Map<String, dynamic>? algorithmParams;
  final int newCardsPerDay;
  final int reviewsPerDay;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String backgroundColor;

   const DeckEntity({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    this.coverImagePath,
    this.parentDeckId,
    required this.algorithmType,
    this.algorithmParams,
    required this.newCardsPerDay,
    required this.reviewsPerDay,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
    this.backgroundColor = '#D78989',
  });
}