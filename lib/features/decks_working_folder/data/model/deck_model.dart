import 'package:emoria_anki_like/features/decks_working_folder/domain/entities/deck_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'deck_model.g.dart';

// ── Custom converters ────────────────────────────────────────────────────────

/// Converts between [AlgoType] enum and its JSON string representation.
class AlgoTypeConverter implements JsonConverter<AlgoType, String> {
  const AlgoTypeConverter();

  @override
  AlgoType fromJson(String json) =>
      AlgoType.values.firstWhere((e) => e.name == json,
          orElse: () => AlgoType.sm2);

  @override
  String toJson(AlgoType object) => object.name;
}

/// Converts between [DateTime] and an ISO-8601 string stored in the database.
class DateTimeConverter implements JsonConverter<DateTime, String> {
  const DateTimeConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(json);

  @override
  String toJson(DateTime object) => object.toIso8601String();
}

// ── Model ────────────────────────────────────────────────────────────────────

@JsonSerializable(fieldRename: FieldRename.snake)
@AlgoTypeConverter()
@DateTimeConverter()
class DeckModel extends DeckEntity {
  const DeckModel({
    required super.id,
    required super.userId,
    required super.name,
    super.description,
    super.coverImagePath,
    super.parentDeckId,
    required super.algorithmType,
    super.algorithmParams,
    required super.newCardsPerDay,
    required super.reviewsPerDay,
    required super.isArchived,
    required super.createdAt,
    required super.updatedAt, 
    super.backgroundColor,
  });

  /// Creates a [DeckModel] from a Supabase / JSON map.
  factory DeckModel.fromJson(Map<String, dynamic> json) =>
      _$DeckModelFromJson(json);

  /// Converts this model to a JSON map suitable for Supabase.
  Map<String, dynamic> toJson() => _$DeckModelToJson(this);
}
