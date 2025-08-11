import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/message_file_box.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/providers/chat_notifier.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(padding: EdgeInsetsGeometry.all(4.0),
        child: CircleAvatar(
        backgroundImage: NetworkImage('https://tse4.mm.bing.net/th/id/OIP.dQJvzeKb7OFdq-TXYgmPpwAAAA?rs=1&pid=ImgDetMain&o=7&rm=3'),

        ),
        ),
        title: Text('Kratos'),
        centerTitle: false,
      ),
      body: ChatView(),
    );
  }
}

class ChatView extends ConsumerStatefulWidget {
  const ChatView({
    super.key,
  });

  @override
  ConsumerState<ChatView> createState() => _ChatViewState();
}
class _ChatViewState extends ConsumerState<ChatView> {
  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(chatProvider);
    final chatNotifier = ref.read(chatProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          children: [
            Expanded(
              child: messagesAsync.when(
                data: (messages) => ListView.builder(
                  controller: chatNotifier.chatScrollController,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    return message.fromWho == FromWho.hers
                        ? HerMessageBubble(
                            text: message.text,
                            imageUrl: message.imageUrl,
                          )
                        : MyMessageBubble(
                            text: message.text,
                          );
                  },
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Center(child: Text('Error: $e')),
              ),
            ),
            MessageFileBox(
              onValue: (value) {
                chatNotifier.sendMessage(value);
              },
            )
          ],
        ),
      ),
    );
  }
}