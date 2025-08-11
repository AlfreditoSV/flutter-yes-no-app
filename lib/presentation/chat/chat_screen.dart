import 'package:flutter/material.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/message_file_box.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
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

class ChatView extends StatelessWidget {
  const ChatView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context,index) {
              return index%2==0?HerMessageBubble():MyMessageBubble();
              },
            ) 
            ),
            MessageFileBox()
          ],
        ),
      ),
    );
  }
}