import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return GestureDetector(
          onTap: () {
            languageProvider.toggleLanguage();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.mediumGray),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'EN',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: languageProvider.currentLanguage == 'en' 
                        ? AppColors.primaryBlue 
                        : AppColors.textSecondary,
                    fontWeight: languageProvider.currentLanguage == 'en' 
                        ? FontWeight.w600 
                        : FontWeight.w400,
                  ),
                ),
                const Text(' / '),
                Text(
                  'हिं',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: languageProvider.currentLanguage == 'hi' 
                        ? AppColors.primaryBlue 
                        : AppColors.textSecondary,
                    fontWeight: languageProvider.currentLanguage == 'hi' 
                        ? FontWeight.w600 
                        : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
