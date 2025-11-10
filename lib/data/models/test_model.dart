import 'package:freezed_annotation/freezed_annotation.dart';

part 'test_model.freezed.dart';
part 'test_model.g.dart';

/// Build Runner 테스트용 모델
@freezed
class TestModel with _$TestModel {
  const factory TestModel({
    required String id,
    required String name,
    String? description,
    @Default(0) int count,
  }) = _TestModel;

  factory TestModel.fromJson(Map<String, dynamic> json) =>
      _$TestModelFromJson(json);
}

