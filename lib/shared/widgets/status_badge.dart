import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum BadgeStatus {
  inProgress,
  completed,
  pending,
  available,
  hidden,
  highPriority,
  mediumPriority,
  lowPriority,
}

/// Badge de status usado nas telas de tarefas
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.status,
    this.customLabel,
  });

  final BadgeStatus status;
  final String?     customLabel;

  String get _label {
    if (customLabel != null) return customLabel!;
    switch (status) {
      case BadgeStatus.inProgress:    return 'EM ANDAMENTO';
      case BadgeStatus.completed:     return 'CONCLUÍDA';
      case BadgeStatus.pending:       return 'PENDENTE';
      case BadgeStatus.available:     return 'DISPONÍVEL';
      case BadgeStatus.hidden:        return 'OCULTA';
      case BadgeStatus.highPriority:  return 'ALTA PRIORIDADE';
      case BadgeStatus.mediumPriority:return 'MÉDIA PRIORIDADE';
      case BadgeStatus.lowPriority:   return 'BAIXA PRIORIDADE';
    }
  }

  Color get _color {
    switch (status) {
      case BadgeStatus.inProgress:    return AppColors.statusInProgress;
      case BadgeStatus.completed:     return AppColors.statusCompleted;
      case BadgeStatus.pending:       return AppColors.statusPending;
      case BadgeStatus.available:     return AppColors.statusAvailable;
      case BadgeStatus.hidden:        return AppColors.statusHidden;
      case BadgeStatus.highPriority:  return AppColors.priorityHigh;
      case BadgeStatus.mediumPriority:return AppColors.priorityMedium;
      case BadgeStatus.lowPriority:   return AppColors.priorityLow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.18),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _color.withOpacity(0.4), width: 1),
      ),
      child: Text(
        _label,
        style: TextStyle(
          fontFamily:    'Inter',
          fontSize:      10,
          fontWeight:    FontWeight.w700,
          color:         _color,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
