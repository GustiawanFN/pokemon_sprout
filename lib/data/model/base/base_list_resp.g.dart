// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_list_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseListResp<T> _$BaseListRespFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    BaseListResp<T>(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: _$nullableGenericFromJson(json['results'], fromJsonT),
    );

Map<String, dynamic> _$BaseListRespToJson<T>(
  BaseListResp<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': _$nullableGenericToJson(instance.results, toJsonT),
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);
