import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Logo oficial do Agiu Ágil
/// Pode ser usado em qualquer tamanho via [size]
class AgiuLogo extends StatelessWidget {
  const AgiuLogo({
    super.key,
    this.size       = 48,
    this.showLabel  = false,
    this.darkMode   = true,
  });

  final double size;
  final bool   showLabel;
  final bool   darkMode;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Ícone
        Container(
          width:  size,
          height: size,
          decoration: BoxDecoration(
            gradient: AppColors.blueGradient,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: AppColors.glowBlue,
          ),
          child: Center(
            child: Icon(
              Icons.bolt_rounded,
              color: Colors.white,
              size:  size * 0.58,
            ),
          ),
        ),

        if (showLabel) ...[
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'AGIU ',
                      style: TextStyle(
                        fontFamily:    'Inter',
                        fontSize:      size * 0.42,
                        fontWeight:    FontWeight.w800,
                        color: darkMode
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                        letterSpacing: 2,
                      ),
                    ),
                    TextSpan(
                      text: 'ÁGIL',
                      style: TextStyle(
                        fontFamily:    'Inter',
                        fontSize:      size * 0.42,
                        fontWeight:    FontWeight.w800,
                        color:         AppColors.primaryBlue,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Gestão Ágil Educacional',
                style: TextStyle(
                  fontFamily:    'Inter',
                  fontSize:      size * 0.22,
                  fontWeight:    FontWeight.w500,
                  color: darkMode
                      ? AppColors.textTertiaryDark
                      : AppColors.textTertiaryLight,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
