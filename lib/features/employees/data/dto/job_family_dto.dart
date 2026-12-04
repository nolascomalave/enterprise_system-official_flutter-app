import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/employee.dart';

part 'job_family_dto.freezed.dart';
part 'job_family_dto.g.dart';

/// Familia de puestos (`GET /job-families`).
@freezed
abstract class JobFamilyDto with _$JobFamilyDto {
  const factory JobFamilyDto({
    String? id,
    String? name,
    String? code,
    String? description,
  }) = _JobFamilyDto;

  factory JobFamilyDto.fromJson(Map<String, dynamic> json) =>
      _$JobFamilyDtoFromJson(json);
}

extension JobFamilyDtoMapper on JobFamilyDto {
  JobFamily toEntity() => JobFamily(
    id: id ?? '',
    name: name ?? '—',
    code: code ?? '',
    description: description,
  );
}
