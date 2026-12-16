import 'package:flutter/foundation.dart';

import '../models/chat_model.dart';
import '../services/chat_service.dart';

class ChatController extends ChangeNotifier {
  ChatController({ChatService? service})
    : _state = (service ?? ChatService()).load();

  final ChatModel _state;

  ChatModel get state => _state;
}
