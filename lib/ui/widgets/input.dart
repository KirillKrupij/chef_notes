import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../data/styles.dart';

enum CHNODTextInputType { text, number, double, multiline }

class CHNODTextInput extends StatelessWidget {
  final bool showBorder;
  final String hintText;
  final CHNODTextInputType type;
  final int? maxLength;
  final TextEditingController controller;

  const CHNODTextInput({
    super.key,
    this.showBorder = false,
    required this.hintText,
    this.maxLength,
    required this.controller,
    this.type = CHNODTextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: showBorder ? const BoxDecoration(border: cnhokBorder) : null,
      padding: const EdgeInsets.symmetric(
        vertical: chnokLargeDefaultPadding * 0.75,
      ),
      constraints: type == CHNODTextInputType.multiline
          ? const BoxConstraints(minHeight: 125)
          : null,
      child: TextFormField(
        controller: controller,
        maxLength:
            maxLength ??
            (type == CHNODTextInputType.text
                ? 20
                : type == CHNODTextInputType.number
                ? 3
                : type == CHNODTextInputType.double
                ? 10
                : 300),
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w400,
          height: 22 / 17,
          letterSpacing: 0,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          isCollapsed: true,
          counterText: '',
          hintStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w400,
            height: 22 / 17,
            letterSpacing: 0,
            color: Color.fromRGBO(0, 0, 0, 0.3),
          ),
        ),
        maxLines: type == CHNODTextInputType.multiline ? null : 1,
        textInputAction: TextInputAction.done,
        keyboardType: type == CHNODTextInputType.number
            ? TextInputType.number
            : type == CHNODTextInputType.double
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        inputFormatters: type == CHNODTextInputType.number
            ? [FilteringTextInputFormatter.digitsOnly]
            : type == CHNODTextInputType.double
            ? [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d{0,3}([.,]\d{0,2})?'),
                ),
              ]
            : null,
      ),
    );
  }
}
