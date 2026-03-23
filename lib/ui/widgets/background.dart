import 'package:flutter/material.dart';

class CHNODBackgroundImage extends StatelessWidget {
  final String src;
  final Alignment alignment;

  const CHNODBackgroundImage({
    super.key,
    required this.src,
    // this.alignment = Alignment.bottomCenter,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      src,
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      fit: BoxFit.cover,
      alignment: alignment,
    );
  }
}
