import 'dart:async';

import 'package:finals/chat_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ChatController {
  final supabase = Supabase.instance.client;

  final _messagesController = StreamController<List<Message>>.broadcast();
  Stream<List<Message>> get messagesStream => _messagesController.stream;

  List<Message> _messages = [];
  RealtimeChannel? _channel;

  Future<void> loadMessages() async {
    try {
      final data = await supabase
          .from('messages')
          .select()
          .order('created_at', ascending: true);

      _messages = (data as List).map((item) => Message.fromMap(item)).toList();
      _messagesController.add(List.unmodifiable(_messages));
    } catch (e) {
      _messagesController.addError("Failed to load messages: $e");
    }
  }

  void subscribeToMessages() {
    _channel = supabase
        .channel('public:messages')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          callback: (payload) {
            final newMessage = Message.fromMap(payload.newRecord);
            
            // Prevent duplicate entries if the write also triggered a local update
            if (!_messages.any((m) => m.id == newMessage.id)) {
              _messages.add(newMessage);
              _messagesController.add(List.from(_messages));
            }
          },
        )
        .subscribe();
  }

  Future<void> sendMessage(String username, String message) async {
    try {
      final newMessage = Message(username: username, message: message);
      // We don't manually add to _messages here because the 
      // subscription callback will handle it once the DB confirms the insert.
      await supabase.from('messages').insert(newMessage.toMap());
    } catch (e) {
      print("Error sending message: $e");
      rethrow; 
    }
  }

  void dispose() {
    if (_channel != null) {
      supabase.removeChannel(_channel!);
    }
    _messagesController.close();
  }
}