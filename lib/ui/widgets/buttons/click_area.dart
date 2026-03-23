import 'package:flutter/material.dart';

class CHNOClickArea extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const CHNOClickArea({
    super.key,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      focusColor: Colors.transparent,
      child: child,
    );
  }
}
