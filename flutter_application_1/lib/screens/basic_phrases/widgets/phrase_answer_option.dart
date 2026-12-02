import 'package:flutter/material.dart';

// Botón reutilizable para las opciones de respuesta en ejercicios de frases
class PhraseAnswerOption extends StatelessWidget {
  final String primaryText;
  final String? secondaryText;
  final bool answered;
  final bool isCorrect;
  final bool isSelected;
  final VoidCallback onTap;

  const PhraseAnswerOption({
    super.key,
    required this.primaryText,
    this.secondaryText,
    required this.answered,
    required this.isCorrect,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.white;
    Color borderColor = const Color(0xFFF6C99B);
    Color textColor = const Color(0xFF273B68);

    if (answered) {
      if (isCorrect) {
        bgColor = const Color(0xFFE8F5E9);
        borderColor = const Color(0xFF4CAF50);
        textColor = const Color(0xFF2E7D32);
      } else if (isSelected) {
        bgColor = const Color(0xFFFFEBEE);
        borderColor = const Color(0xFFE53935);
        textColor = const Color(0xFFC62828);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: answered ? null : onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            disabledBackgroundColor: bgColor,
            foregroundColor: textColor,
            disabledForegroundColor: textColor,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: borderColor, width: 2),
            ),
          ),
          child: Column(
            children: [
              Text(
                primaryText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  fontFamily: 'Nunito',
                ),
              ),
              if (secondaryText != null) ...[
                const SizedBox(height: 2),
                Text(
                  secondaryText!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: textColor.withValues(alpha: 0.8),
                    fontFamily: 'Nunito',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
