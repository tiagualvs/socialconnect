import 'package:freezed_annotation/freezed_annotation.dart';

part 'page_entity.freezed.dart';

@freezed
abstract class PageEntity<T> with _$PageEntity<T> {
  const PageEntity._();

  const factory PageEntity({
    required int page,
    @JsonKey(name: 'per_page') required int perPage,
    required int total,
    required List<T> data,
    @JsonKey(name: 'has_next') required bool hasNext,
    @JsonKey(name: 'has_previous') required bool hasPrevious,
  }) = _PageEntity;

  Map<String, dynamic> toJson({
    required List<Map<String, dynamic>> Function(List<T> source) transform,
  }) => {
    'page': page,
    'per_page': perPage,
    'total': total,
    'data': transform(data),
    'has_next': hasNext,
    'has_previous': hasPrevious,
  };

  factory PageEntity.fromJson(
    Map<String, dynamic> json, {
    required List<T> Function(List<Map<String, dynamic>> source) transform,
  }) {
    return PageEntity(
      page: json['page'],
      perPage: json['per_page'],
      total: json['total'],
      data: transform(json['data']),
      hasNext: json['has_next'],
      hasPrevious: json['has_previous'],
    );
  }
}
