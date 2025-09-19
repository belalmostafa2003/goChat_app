import 'package:chat_app/constants.dart';

class Message {
  final String message;
  final String id;
  // final String date;

  Message(this.message, this.id);

  factory Message.fromJson(jsonData) {
    return Message(jsonData[kMessage], jsonData[kId]);
  }
}

// ,jsonData[kDate]
