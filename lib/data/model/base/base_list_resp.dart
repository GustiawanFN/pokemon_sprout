// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'base_list_resp.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseListResp<T> {
  final int count;
  final String? next;
  final String? previous;
  final T? results;

  const BaseListResp({required this.count, this.next, this.previous, this.results});

  factory BaseListResp.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) => _$BaseListRespFromJson(json, fromJsonT);
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) => _$BaseListRespToJson(this, toJsonT);
}
