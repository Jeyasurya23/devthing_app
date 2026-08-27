import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class ThreadStats extends StatelessWidget {
  final int answers;
  final int views;
  final int votes;
  final bool isUpvoted;
  final bool hasAiAnswer;
  final VoidCallback onUpvote;

  const ThreadStats({
    super.key,
    required this.answers,
    required this.views,
    required this.votes,
    required this.isUpvoted,
    required this.hasAiAnswer,
    required this.onUpvote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
              color: context.colors.accent.withValues(alpha: 0.3), width: 1),
          bottom: BorderSide(
              color: context.colors.accent.withValues(alpha: 0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          _UpvoteButton(votes: votes, isUpvoted: isUpvoted, onTap: onUpvote),
          const SizedBox(width: 16),
          _stat(context, Icons.chat_bubble_outline_rounded,
              '$answers ${answers == 1 ? 'answer' : 'answers'}'),
          const SizedBox(width: 16),
          _stat(context, Icons.visibility_outlined, '$views views'),
          if (hasAiAnswer) ...[
            const Spacer(),
            _stat(context, Icons.auto_awesome_rounded, AppStrings.devAI,
                color: context.colors.accent),
          ],
        ],
      ),
    );
  }
}

class _UpvoteButton extends StatelessWidget {
  const _UpvoteButton({
    required this.votes,
    required this.isUpvoted,
    required this.onTap,
  });

  final int votes;
  final bool isUpvoted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isUpvoted
              ? context.colors.accent.withValues(alpha: 0.12)
              : context.colors.surface2,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUpvoted
                ? context.colors.accent.withValues(alpha: 0.5)
                : context.colors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isUpvoted
                  ? Icons.arrow_upward_rounded
                  : Icons.arrow_upward_outlined,
              size: 16,
              color: isUpvoted ? context.colors.accent : context.colors.text2,
            ),
            const SizedBox(width: 5),
            Text(
              votes.toString(),
              style: AppTypography.body3(
                isUpvoted ? context.colors.accent : context.colors.text2,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _stat(BuildContext context, IconData icon, String value,
    {Color? color}) {
  final c = color ?? context.colors.text2;
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 16, color: c),
      const SizedBox(width: 5),
      Text(value, style: AppTypography.body3(c)),
    ],
  );
}