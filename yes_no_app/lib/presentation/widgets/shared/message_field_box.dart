import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {

  final ValueChanged<String> onValue;

  const MessageFieldBox({
    super.key, 
    required this.onValue
  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;
    final _textController = TextEditingController();
    final _focusNode = FocusNode();

    final outlineInputBorder = UnderlineInputBorder(
      borderSide: BorderSide(
        color: Colors.transparent
      ),
      borderRadius: BorderRadius.circular(40)
    );

    final inputDecoration = InputDecoration(
      hintText: 'End your message with a "??"',
      enabledBorder: outlineInputBorder,
      focusedBorder: outlineInputBorder,
      filled: true,
      suffixIcon: IconButton(
        icon: Icon( Icons.send_outlined ),
        onPressed: () {
          final textValue = _textController.value.text;
          onValue(textValue);
        },
      )
    );

    return TextFormField(
      onTapOutside: (event) {
        _focusNode.unfocus();
      },
      controller: _textController,
      focusNode: _focusNode,
      decoration: inputDecoration,
      onFieldSubmitted: (value) {
        _textController.clear();
        _focusNode.requestFocus();
        onValue(value);
      },
    );
  }
}