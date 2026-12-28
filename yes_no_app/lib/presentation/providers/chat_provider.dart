
import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {

  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  List<Message> messages = [];

  Future<void> sendMessage( String text ) async {

    if( text.isEmpty ) return;

    final newMessage = Message(
      fromWho: FromWho.mine,
      text: text
    );

    messages.add(newMessage);

    if( text.endsWith('?') ) {
      await herReply();
    }

    notifyListeners();

    moveScrollToBottom();

  }

  Future<void> herReply() async {
    final herMessage = await getYesNoAnswer.getAnswer();
    messages.add(herMessage);
    notifyListeners();

    moveScrollToBottom();
  }

  Future<void> moveScrollToBottom() async {

    await Future.delayed(
      Duration(milliseconds: 100)
    );

    chatScrollController.animateTo(
      curve: Curves.bounceIn,
      duration: Duration(milliseconds: 500),
      chatScrollController.position.maxScrollExtent // Permite scrollear al máximo
    );

  }

}