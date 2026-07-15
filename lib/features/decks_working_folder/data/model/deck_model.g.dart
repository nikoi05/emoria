// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeckModel _$DeckModelFromJson(Map<String, dynamic> json) => DeckModel(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  coverImagePath: json['cover_image_path'] as String?,
  parentDeckId: json['parent_deck_id'] as String?,
  algorithmType: const AlgoTypeConverter().fromJson(
    json['algorithm_type'] as String,
  ),
  algorithmParams: json['algorithm_params'] as Map<String, dynamic>?,
  newCardsPerDay: (json['new_cards_per_day'] as num).toInt(),
  reviewsPerDay: (json['reviews_per_day'] as num).toInt(),
  isArchived: json['is_archived'] as bool,
  createdAt: const DateTimeConverter().fromJson(json['created_at'] as String),
  updatedAt: const DateTimeConverter().fromJson(json['updated_at'] as String), 
  backgroundColor: json['background_color'] as String? ?? '#D78989',
);

Map<String, dynamic> _$DeckModelToJson(DeckModel instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'name': instance.name,
  'description': instance.description,
  'cover_image_path': instance.coverImagePath,
  'parent_deck_id': instance.parentDeckId,
  'algorithm_type': const AlgoTypeConverter().toJson(instance.algorithmType),
  'algorithm_params': instance.algorithmParams,
  'new_cards_per_day': instance.newCardsPerDay,
  'reviews_per_day': instance.reviewsPerDay,
  'is_archived': instance.isArchived,
  'created_at': const DateTimeConverter().toJson(instance.createdAt),
  'updated_at': const DateTimeConverter().toJson(instance.updatedAt),
  'background_color': instance.backgroundColor,
};
