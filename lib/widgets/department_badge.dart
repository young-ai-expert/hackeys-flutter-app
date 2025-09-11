import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../utils/constants.dart';

class DepartmentBadge extends StatelessWidget {
  final String department;
  final bool isSmall;

  const DepartmentBadge({
    super.key,
    required this.department,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    final departmentInfo = _getDepartmentInfo(department);
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmall ? 8 : 12,
        vertical: isSmall ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: departmentInfo['color'],
        borderRadius: BorderRadius.circular(isSmall ? 12 : 16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            departmentInfo['icon'],
            size: isSmall ? 12 : 16,
            color: departmentInfo['iconColor'],
          ),
          const SizedBox(width: 4),
          Text(
            _getShortDepartmentName(department),
            style: (isSmall ? AppTextStyles.bodySmall : AppTextStyles.bodyMedium).copyWith(
              color: departmentInfo['textColor'],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getDepartmentInfo(String department) {
    switch (department.toLowerCase()) {
      case 'roads & transport':
      case 'roads':
        return {
          'color': AppColors.warningOrange.withOpacity(0.1),
          'textColor': AppColors.warningOrange,
          'iconColor': AppColors.warningOrange,
          'icon': Icons.construction,
        };
      case 'electricity board':
      case 'electricity':
        return {
          'color': Colors.yellow.withOpacity(0.1),
          'textColor': Colors.orange.shade700,
          'iconColor': Colors.orange.shade700,
          'icon': Icons.electrical_services,
        };
      case 'sanitation & waste':
      case 'sanitation':
        return {
          'color': AppColors.successGreen.withOpacity(0.1),
          'textColor': AppColors.successGreen,
          'iconColor': AppColors.successGreen,
          'icon': Icons.delete_outline,
        };
      case 'water supply':
      case 'water':
        return {
          'color': Colors.blue.withOpacity(0.1),
          'textColor': Colors.blue.shade700,
          'iconColor': Colors.blue.shade700,
          'icon': Icons.water_drop,
        };
      case 'public parks':
      case 'parks':
        return {
          'color': Colors.green.withOpacity(0.1),
          'textColor': Colors.green.shade700,
          'iconColor': Colors.green.shade700,
          'icon': Icons.park,
        };
      case 'law & order':
      case 'police':
        return {
          'color': AppColors.errorRed.withOpacity(0.1),
          'textColor': AppColors.errorRed,
          'iconColor': AppColors.errorRed,
          'icon': Icons.security,
        };
      default:
        return {
          'color': AppColors.mediumGray.withOpacity(0.1),
          'textColor': AppColors.textSecondary,
          'iconColor': AppColors.textSecondary,
          'icon': Icons.category,
        };
    }
  }

  String _getShortDepartmentName(String department) {
    switch (department.toLowerCase()) {
      case 'roads & transport':
        return 'Roads';
      case 'electricity board':
        return 'Electricity';
      case 'sanitation & waste':
        return 'Sanitation';
      case 'water supply':
        return 'Water';
      case 'public parks':
        return 'Parks';
      case 'law & order':
        return 'Police';
      default:
        return department.length > 12 ? department.substring(0, 12) : department;
    }
  }
}
