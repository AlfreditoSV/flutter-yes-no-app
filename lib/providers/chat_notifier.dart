import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answare.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/domain/entities/yes_no.dart';

part 'chat_notifier.g.dart';

@riverpod
class Chat extends _$Chat {

  final ScrollController chatScrollController=ScrollController();
  
  @override
  Future<List<Message>> build() async {
    return [];
  }

  Future<void> sendMessage(String text) async {
    if(text.isEmpty) return;
    
    final currentMessages=await future;
    final newMessage = Message(text: text, fromWho: FromWho.mine);

   currentMessages.add(newMessage);
    
    if(text.endsWith('?')){
      final yesNoImageUrl=await getYesNoAnsware();
      final newMessageHere=Message(text: '',imageUrl:yesNoImageUrl.image, fromWho: FromWho.hers);
      currentMessages.add(newMessageHere);
    }

    state = AsyncValue.data(currentMessages);
    moveScrollBottom();
  }

  Future<YesNo> getYesNoAnsware ()async{
    final response=await GetYesNoAnsware().getYesNoAnsware();
    return response;
  }

  void moveScrollBottom(){
    chatScrollController.animateTo(
      chatScrollController.position.extentTotal, 
      duration: Duration(milliseconds: 300), 
      curve: Curves.easeOutSine
      );
  }

}
