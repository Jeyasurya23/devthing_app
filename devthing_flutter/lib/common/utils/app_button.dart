import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? textColor;
  final VoidCallback? onPressed;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.textColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? context.colors.accent,
        fixedSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: isLoading
          ? SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation(
                  textColor ?? (context.isDark ? Colors.white : Colors.black),
                ),
              ),
            )
          : Text(
              text,
              style: TextStyle(
                color:
                    textColor ?? (context.isDark ? Colors.black : Colors.white),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }
}

class AppButtonIcon extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final Color darkButtonColor;
  final Color buttonColor;
  final VoidCallback onPressed;

  const AppButtonIcon({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon,
    required this.color,
    required this.darkButtonColor,
    required this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: color,
        fixedSize: Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(width: 2, color: context.colors.accent),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: context.isDark ? darkButtonColor : buttonColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class AppButtonImage extends StatelessWidget {
  final String text;
  final String image;
  final Color color;
  final Color darkButtonColor;
  final Color buttonColor;
  final VoidCallback onPressed;

  const AppButtonImage({
    super.key,
    required this.text,
    required this.onPressed,
    required this.color,
    required this.darkButtonColor,
    required this.buttonColor,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: color,
        fixedSize: Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(width: 2, color: context.colors.accent),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, width: 20, height: 20),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: context.isDark ? darkButtonColor : buttonColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
