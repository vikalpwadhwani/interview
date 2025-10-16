import 'package:flutter/material.dart';
import '../../core/utils/responsive_helper.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fontSize = ResponsiveHelper.getResponsiveFontSize(context, 16);

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: SizedBox(
        height: 50,
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: fontSize * 1.2),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      text,
                      style: TextStyle(fontSize: fontSize),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
