// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usecase_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$addMemberToGroupHash() => r'1159554e8edf4e98ad2c10e630748a5fd96e76ff';

/// Provider para AddMemberToGroup use case
///
/// Use case que orquestra a adição de um novo membro ao grupo:
/// - Validação de permissões
/// - Criação do GroupMember
/// - Logging automático da atividade
///
/// Copied from [addMemberToGroup].
@ProviderFor(addMemberToGroup)
final addMemberToGroupProvider = AutoDisposeProvider<AddMemberToGroup>.internal(
  addMemberToGroup,
  name: r'addMemberToGroupProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$addMemberToGroupHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AddMemberToGroupRef = AutoDisposeProviderRef<AddMemberToGroup>;
String _$promoteMemberToAdminHash() =>
    r'fc43101d7426caabe98d1b6b02ba81423b9b0d58';

/// Provider para PromoteMemberToAdmin use case
///
/// Use case que promove um membro a Administrador:
/// - Apenas Super Admin pode promover
/// - Membro promovido recebe todas as permissões de Admin
/// - Logging automático da atividade
///
/// Copied from [promoteMemberToAdmin].
@ProviderFor(promoteMemberToAdmin)
final promoteMemberToAdminProvider =
    AutoDisposeProvider<PromoteMemberToAdmin>.internal(
  promoteMemberToAdmin,
  name: r'promoteMemberToAdminProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$promoteMemberToAdminHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PromoteMemberToAdminRef = AutoDisposeProviderRef<PromoteMemberToAdmin>;
String _$removeMemberFromGroupHash() =>
    r'91dd937b5fa1d76edf284c0acb848c95ca105a39';

/// Provider para RemoveMemberFromGroup use case
///
/// Use case que remove um membro do grupo:
/// - Apenas Admins podem remover
/// - Não pode remover Super Admin
/// - Cascade updates automáticos (Group.memberIds, adminIds, etc.)
/// - Logging automático da atividade
///
/// Copied from [removeMemberFromGroup].
@ProviderFor(removeMemberFromGroup)
final removeMemberFromGroupProvider =
    AutoDisposeProvider<RemoveMemberFromGroup>.internal(
  removeMemberFromGroup,
  name: r'removeMemberFromGroupProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$removeMemberFromGroupHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RemoveMemberFromGroupRef
    = AutoDisposeProviderRef<RemoveMemberFromGroup>;
String _$transferSuperAdminHash() =>
    r'1dfe9ca1e0f5c6850a0b7e7987374073588bbef1';

/// Provider para TransferSuperAdmin use case
///
/// Use case que transfere propriedade do grupo:
/// - Apenas Super Admin atual pode transferir
/// - Antigo Super Admin torna-se Admin (mantém permissões)
/// - Novo membro torna-se Super Admin
/// - Operação atômica
/// - Logging automático da atividade
///
/// Copied from [transferSuperAdmin].
@ProviderFor(transferSuperAdmin)
final transferSuperAdminProvider =
    AutoDisposeProvider<TransferSuperAdmin>.internal(
  transferSuperAdmin,
  name: r'transferSuperAdminProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transferSuperAdminHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TransferSuperAdminRef = AutoDisposeProviderRef<TransferSuperAdmin>;
String _$updateMemberPermissionsHash() =>
    r'1b4cbba467b446a5da7fc2db0bda56a2857c4a51';

/// Provider para UpdateMemberPermissions use case
///
/// Use case que atualiza permissões de um membro:
/// - Apenas Admins podem alterar permissões
/// - Não pode alterar permissões de Admins (têm todas)
/// - Não pode alterar próprias permissões
/// - Logging automático com diff de permissões
///
/// Copied from [updateMemberPermissions].
@ProviderFor(updateMemberPermissions)
final updateMemberPermissionsProvider =
    AutoDisposeProvider<UpdateMemberPermissions>.internal(
  updateMemberPermissions,
  name: r'updateMemberPermissionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$updateMemberPermissionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UpdateMemberPermissionsRef
    = AutoDisposeProviderRef<UpdateMemberPermissions>;
String _$createGroupInviteHash() => r'da465069c7bbfa4e836ace9e28feea014cb5333c';

/// Provider para CreateGroupInvite use case
///
/// Use case que cria convites para o grupo:
/// - Apenas Admins podem criar
/// - Gera código único de 6 dígitos
/// - Validade configurável (padrão: 72h)
/// - Logging automático da atividade
///
/// Copied from [createGroupInvite].
@ProviderFor(createGroupInvite)
final createGroupInviteProvider =
    AutoDisposeProvider<CreateGroupInvite>.internal(
  createGroupInvite,
  name: r'createGroupInviteProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$createGroupInviteHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CreateGroupInviteRef = AutoDisposeProviderRef<CreateGroupInvite>;
String _$validateAndUseInviteHash() =>
    r'd59bc7b45e288c90603075c65c5114e7b3a7cb53';

/// Provider para ValidateAndUseInvite use case
///
/// Use case que valida e usa convite para entrar no grupo:
/// - Valida código (ativo, não expirado, não maxed out)
/// - Adiciona utilizador ao grupo como Member
/// - Incrementa uso do convite
/// - Desativa convite se atingir máximo de usos
/// - Logging automático da atividade
///
/// Copied from [validateAndUseInvite].
@ProviderFor(validateAndUseInvite)
final validateAndUseInviteProvider =
    AutoDisposeProvider<ValidateAndUseInvite>.internal(
  validateAndUseInvite,
  name: r'validateAndUseInviteProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$validateAndUseInviteHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ValidateAndUseInviteRef = AutoDisposeProviderRef<ValidateAndUseInvite>;
String _$createGroupAndAddCreatorHash() =>
    r'65d0e40c333c97f6fbdab5111fc3f7b4473e70ef';

/// Provider para CreateGroupAndAddCreator use case
///
/// Use case para onboarding - cria grupo e adiciona criador como Super Admin:
/// - Cria o grupo (Group entity)
/// - Atualiza UserProfile.groupId do criador
/// - Adiciona criador como GroupMember com Super Admin
/// - Logging automático da atividade
///
/// Copied from [createGroupAndAddCreator].
@ProviderFor(createGroupAndAddCreator)
final createGroupAndAddCreatorProvider =
    AutoDisposeProvider<CreateGroupAndAddCreator>.internal(
  createGroupAndAddCreator,
  name: r'createGroupAndAddCreatorProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$createGroupAndAddCreatorHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CreateGroupAndAddCreatorRef
    = AutoDisposeProviderRef<CreateGroupAndAddCreator>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
