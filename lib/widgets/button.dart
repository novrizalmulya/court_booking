import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final VoidCallback? onPressed;
  final double heightButton;
  final double widthButton;
  final double fontSize;
  final ButtonStyle? style;
  final TextStyle? textStyle;
  const CustomButton({
    super.key,
    required this.textButton,
    required this.onPressed,
    this.fontSize = 16,
    this.heightButton = 50,
    this.widthButton = double.infinity,
    this.style = null,
    this.textStyle = null,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthButton,
      height: heightButton,
      child: ElevatedButton(
        onPressed: onPressed,
        style: style ?? ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15),
          ),
        ),
        child: Text(
          textButton,
          style: textStyle ?? TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
