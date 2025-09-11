import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';

class VoteButtons extends StatelessWidget {
  final int upvotes;
  final int downvotes;
  final String? userVote; // 'up', 'down', or null
  final Function(String voteType)? onVote;
  final VoidCallback? onShare;
  final VoidCallback? onReport;

  const VoteButtons({
    super.key,
    required this.upvotes,
    required this.downvotes,
    this.userVote,
    this.onVote,
    this.onShare,
    this.onReport,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side: Voting buttons
        Row(
          children: [
            // Upvote Button
            _buildVoteButton(
              icon: userVote == 'up' ? Icons.thumb_up : Icons.thumb_up_outlined,
              count: upvotes,
              isActive: userVote == 'up',
              activeColor: AppColors.successGreen,
              onTap: () => onVote?.call('up'),
            ),
            
            const SizedBox(width: 16),
            
            // Downvote Button (no count shown as requested)
            _buildActionButton(
              icon: userVote == 'down' ? Icons.thumb_down : Icons.thumb_down_outlined,
              isActive: userVote == 'down',
              activeColor: AppColors.errorRed,
              onTap: () => onVote?.call('down'),
            ),
          ],
        ),
        
        // Right side: Action buttons
        Row(
          children: [
            // Share Button
            _buildActionButton(
              icon: Icons.share_outlined,
              onTap: onShare,
            ),
            
            const SizedBox(width: 16),
            
            // Report Button
            _buildActionButton(
              icon: Icons.flag_outlined,
              onTap: onReport,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVoteButton({
    required IconData icon,
    required int count,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? activeColor.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? activeColor : AppColors.mediumGray,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isActive ? activeColor : AppColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              _formatCount(count),
              style: AppTextStyles.bodySmall.copyWith(
                color: isActive ? activeColor : AppColors.textSecondary,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    bool isActive = false,
    Color? activeColor,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isActive 
              ? (activeColor?.withOpacity(0.1) ?? AppColors.mediumGray.withOpacity(0.1))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isActive 
              ? (activeColor ?? AppColors.primaryBlue)
              : AppColors.textSecondary,
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    } else {
      return count.toString();
    }
  }
}
