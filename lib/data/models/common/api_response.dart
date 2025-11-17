import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

/// 공통 API 응답 래퍼
@Freezed(genericArgumentFactories: true)
class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse({
    required ResponseHeader header,
    required T body,
  }) = _ApiResponse<T>;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ApiResponseFromJson<T>(json, fromJsonT);
}

/// 응답 헤더
@freezed
class ResponseHeader with _$ResponseHeader {
  const factory ResponseHeader({
    @JsonKey(name: 'resultCode') required String resultCode,
    @JsonKey(name: 'resultMsg') required String resultMsg,
  }) = _ResponseHeader;

  factory ResponseHeader.fromJson(Map<String, dynamic> json) =>
      _$ResponseHeaderFromJson(json);
}

/// 목록 응답 Body
@Freezed(genericArgumentFactories: true)
class ListBody<T> with _$ListBody<T> {
  const factory ListBody({
    @JsonKey(name: 'numOfRows') required int numOfRows,
    @JsonKey(name: 'pageNo') required int pageNo,
    @JsonKey(name: 'totalCount') required int totalCount,
    @JsonKey(name: 'items') required List<T> items,
  }) = _ListBody<T>;

  factory ListBody.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$ListBodyFromJson<T>(json, fromJsonT);
}

/// 단일 응답 Body
@Freezed(genericArgumentFactories: true)
class SingleBody<T> with _$SingleBody<T> {
  const factory SingleBody({
    @JsonKey(name: 'item') required T item,
  }) = _SingleBody<T>;

  factory SingleBody.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$SingleBodyFromJson<T>(json, fromJsonT);
}