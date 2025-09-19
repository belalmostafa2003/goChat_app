import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:chat_app/wadgets/chat_buble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  static String id = 'ChatPage';

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final ScrollController _controller = ScrollController();
  final FocusNode _focusNode = FocusNode();
  final TextEditingController controller = TextEditingController();

  final CollectionReference messages =
      FirebaseFirestore.instance.collection(kMessagesCollection);

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    controller.dispose();
    super.dispose();
  }

  void _sendMessage(String text, String email) {
    if (text.isNotEmpty) {
      messages.add({
        kMessage: text,
        kCreatedAt: DateTime.now(),
        kId: email,
      });
      controller.clear();
      _focusNode.requestFocus();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_controller.hasClients) {
          _controller.animateTo(
            0.0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)!.settings.arguments as String;

    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(kCreatedAt, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messagesList = snapshot.data!.docs
              .map((doc) => Message.fromJson(doc))
              .toList();

          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Image.asset(kLogo, height: 120),
              centerTitle: true,
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: _controller,
                    itemCount: messagesList.length,
                    itemBuilder: (context, index) {
                      return messagesList[index].id == email
                          ? ChatBuble(message: messagesList[index])
                          : ChatBubleFrind(message: messagesList[index]);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextField(
                    focusNode: _focusNode,
                    controller: controller,
                    onSubmitted: (data) => _sendMessage(data, email),
                    decoration: InputDecoration(
                      hintText: 'Send Message',
                      hintStyle: TextStyle(color: Colors.indigo.shade300),
                      filled: true,
                      fillColor: Colors.indigo.shade50,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 20,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.send, color: kPrimaryColor),
                        onPressed: () => _sendMessage(controller.text, email),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: kPrimaryColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return const Center(child: Text('loading...'));
        }
      },
    );
  }
}
