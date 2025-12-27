import 'package:flutter/material.dart';


class OutlinedText extends StatelessWidget {
  final String text;
  final Color textColor;
  final double fontSize;

  const OutlinedText({
    super.key,
    required this.text,
    required this.textColor,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2
              ..color = Colors.black,
          ),
        ),

        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }
}


class LogoScireBurguer extends StatelessWidget {
  const LogoScireBurguer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        OutlinedText(text: 'Scire ', textColor: Colors.white, fontSize: 40),
        OutlinedText(text: 'Burguer', textColor: Colors.orange, fontSize: 40),
      ],
    );
  }
}