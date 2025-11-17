// lib/features/chat/domain/models/chat_message.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message.freezed.dart';
part 'chat_message.g.dart';

Timestamp? _timestampFromJson(dynamic value) =>
    value is Timestamp ? value : null;
dynamic _timestampToJson(Timestamp? value) => value;

@freezed
class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default('')
    String id,
    required String senderId,
    required String receiverId,
    String? content, // Nullable for image-only messages
    @JsonKey(fromJson: _timestampFromJson, toJson: _timestampToJson)
    Timestamp? timestamp,
    @Default('text') String type, // 'text' or 'image'
    String? imageUrl,
  }) = _ChatMessage;

  factory ChatMessage.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ChatMessage.fromJson(data).copyWith(id: doc.id);
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}