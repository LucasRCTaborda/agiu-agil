import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum ButtonVariant { primary, secondary, ghost, danger, success }

/// Botão padrão do Agiu Ágil
/// Usa o padrão CTA dos mockups: fundo escuro/azul, bordas arredondadas
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading  = false,
    this.variant    = ButtonVariant.primary,
    this.icon,
    this.height     = 56,
    this.width,
    this.fontSize   = 16,
  });

  final String       label;
  final VoidCallback? onPressed;
  final bool         isLoading;
  final ButtonVariant variant;
  final IconData?    icon;
  final double       height;
  final double?      width;
  final double       fontSize;

  Color get _bgColor {
    switch (variant) {
      case ButtonVariant.primary:   return AppColors.primaryBlue;
      case ButtonVariant.secondary: return AppColors.darkCardElevated;
      case ButtonVariant.ghost:     return Colors.transparent;
      case ButtonVariant.danger:    return AppColors.priorityHigh;
      case ButtonVariant.success:   return AppColors.accentGreen;
    }
  }

  Color get _fgColor {
    switch (variant) {
      case ButtonVariant.ghost:
        return AppColors.primaryBlue;
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:  width ?? double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:         _bgColor,
          foregroundColor:         _fgColor,
          disabledBackgroundColor: _bgColor.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(height / 2.8),
            side: variant == ButtonVariant.secondary
                ? const BorderSide(color: AppColors.darkBorder, width: 1.5)
                : BorderSide.none,
          ),
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: isLoading
              ? SizedBox(
                  width:  22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: _fgColor,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: fontSize + 4),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily:    'Inter',
                        fontSize:      fontSize,
                        fontWeight:    FontWeight.w700,
                        letterSpacing: 0.4,
                        color:         _fgColor,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
