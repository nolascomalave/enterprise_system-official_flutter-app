// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_family_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JobFamilyDto _$JobFamilyDtoFromJson(Map<String, dynamic> json) =>
    _JobFamilyDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$JobFamilyDtoToJson(_JobFamilyDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'description': instance.description,
    };
