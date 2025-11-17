// lib/features/auth/domain/entities/group.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'group.freezed.dart';
part 'group.g.dart';

@freezed
class Group with _$Group {
  const Group._();

  const factory Group({
    String? id,
    required String name,
    required String code,
    required String ownerId,             // Mantém para compatibilidade
    required String superAdminId,        // NOVO - ID do Super Admin atual
    String? patientId,                   // NOVO - ID do paciente (null se não tiver)
    String? patientName,                 // NOVO - Nome do paciente (denormalizado)
    required List<String> memberIds,
    required List<String> adminIds,
    @Default({}) Map<String, dynamic> settings,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Group;

  factory Group.fromJson(Map<String, dynamic> json) =>
      _$GroupFromJson(json);

  int get memberCount => memberIds.length;
  bool get hasPatient => patientId != null && patientId!.isNotEmpty;

  bool isAdmin(String userId) => adminIds.contains(userId);
  bool isMember(String userId) => memberIds.contains(userId);
  bool isSuperAdmin(String userId) => superAdminId == userId;
}