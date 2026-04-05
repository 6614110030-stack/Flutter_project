// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AiSummary {
  String get summary => throw _privateConstructorUsedError;
  String get sideEffects => throw _privateConstructorUsedError;
  String get warnings => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  DateTime get cachedAt => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $AiSummaryCopyWith<AiSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AiSummaryCopyWith<$Res> {
  factory $AiSummaryCopyWith(AiSummary value, $Res Function(AiSummary) then) =
      _$AiSummaryCopyWithImpl<$Res, AiSummary>;
  @useResult
  $Res call(
      {String summary,
      String sideEffects,
      String warnings,
      String category,
      DateTime cachedAt});
}

/// @nodoc
class _$AiSummaryCopyWithImpl<$Res, $Val extends AiSummary>
    implements $AiSummaryCopyWith<$Res> {
  _$AiSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? summary = null,
    Object? sideEffects = null,
    Object? warnings = null,
    Object? category = null,
    Object? cachedAt = null,
  }) {
    return _then(_value.copyWith(
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      sideEffects: null == sideEffects
          ? _value.sideEffects
          : sideEffects // ignore: cast_nullable_to_non_nullable
              as String,
      warnings: null == warnings
          ? _value.warnings
          : warnings // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      cachedAt: null == cachedAt
          ? _value.cachedAt
          : cachedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AiSummaryImplCopyWith<$Res>
    implements $AiSummaryCopyWith<$Res> {
  factory _$$AiSummaryImplCopyWith(
          _$AiSummaryImpl value, $Res Function(_$AiSummaryImpl) then) =
      __$$AiSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String summary,
      String sideEffects,
      String warnings,
      String category,
      DateTime cachedAt});
}

/// @nodoc
class __$$AiSummaryImplCopyWithImpl<$Res>
    extends _$AiSummaryCopyWithImpl<$Res, _$AiSummaryImpl>
    implements _$$AiSummaryImplCopyWith<$Res> {
  __$$AiSummaryImplCopyWithImpl(
      _$AiSummaryImpl _value, $Res Function(_$AiSummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? summary = null,
    Object? sideEffects = null,
    Object? warnings = null,
    Object? category = null,
    Object? cachedAt = null,
  }) {
    return _then(_$AiSummaryImpl(
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      sideEffects: null == sideEffects
          ? _value.sideEffects
          : sideEffects // ignore: cast_nullable_to_non_nullable
              as String,
      warnings: null == warnings
          ? _value.warnings
          : warnings // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      cachedAt: null == cachedAt
          ? _value.cachedAt
          : cachedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$AiSummaryImpl implements _AiSummary {
  const _$AiSummaryImpl(
      {required this.summary,
      required this.sideEffects,
      required this.warnings,
      required this.category,
      required this.cachedAt});

  @override
  final String summary;
  @override
  final String sideEffects;
  @override
  final String warnings;
  @override
  final String category;
  @override
  final DateTime cachedAt;

  @override
  String toString() {
    return 'AiSummary(summary: $summary, sideEffects: $sideEffects, warnings: $warnings, category: $category, cachedAt: $cachedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AiSummaryImpl &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.sideEffects, sideEffects) ||
                other.sideEffects == sideEffects) &&
            (identical(other.warnings, warnings) ||
                other.warnings == warnings) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.cachedAt, cachedAt) ||
                other.cachedAt == cachedAt));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, summary, sideEffects, warnings, category, cachedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AiSummaryImplCopyWith<_$AiSummaryImpl> get copyWith =>
      __$$AiSummaryImplCopyWithImpl<_$AiSummaryImpl>(this, _$identity);
}

abstract class _AiSummary implements AiSummary {
  const factory _AiSummary(
      {required final String summary,
      required final String sideEffects,
      required final String warnings,
      required final String category,
      required final DateTime cachedAt}) = _$AiSummaryImpl;

  @override
  String get summary;
  @override
  String get sideEffects;
  @override
  String get warnings;
  @override
  String get category;
  @override
  DateTime get cachedAt;
  @override
  @JsonKey(ignore: true)
  _$$AiSummaryImplCopyWith<_$AiSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
