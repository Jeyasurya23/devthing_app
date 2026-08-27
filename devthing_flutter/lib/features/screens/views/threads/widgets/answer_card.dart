import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/user_tap_target.dart';
import 'package:devthing/features/screens/models/answer_model.dart';
import 'package:flutter/material.dart';

class AnswerCard extends StatelessWidget {
  final AnswerModel answer;
  final bool isOwner;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onUpvote;

  const AnswerCard({
    super.key,
    required this.answer,
    required this.isOwner,
    required this.onEdit,
    required this.onDelete,
    required this.onUpvote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isOwner
            ? context.colors.accent.withValues(alpha: 0.05)
            : context.colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: isOwner
            ? Border.all(
                color: context.colors.accent.withValues(alpha: 0.4),
                width: 0.8,
              )
            : Border.all(color: context.colors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              UserTapTarget(
                userId: answer.user.id,
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: answer.user.username.avatarBgColor,
                  child: Text(
                    answer.user.username.initials,
                    style: AppTypography.body3(
                      answer.user.username.avatarTextColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: UserTapTarget(
                            userId: answer.user.id,
                            child: Text(
                              answer.user.username,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.body2(
                                context.colors.text1,
                              ).copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        if (isOwner) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.accent.withValues(
                                alpha: 0.15,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'You',
                              style: AppTypography.body3(context.colors.accent)
                                  .copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                  ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      answer.createdAt.timeAgo,
                      style: AppTypography.body3(context.colors.text3),
                    ),
                  ],
                ),
              ),
              if (isOwner)
                PopupMenuButton<String>(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.more_horiz_rounded,
                    size: 18,
                    color: context.colors.text2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  onSelected: (value) {
                    if (value == 'edit') onEdit();
                    if (value == 'delete') onDelete();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 16,
                            color: context.colors.text2,
                          ),
                          const SizedBox(width: 8),
                          const Text('Edit'),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline_rounded,
                            size: 16,
                            color: AppColors.error,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Delete',
                            style: TextStyle(color: AppColors.error),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(answer.answer, style: AppTypography.body2(context.colors.text1)),
          const SizedBox(height: 10),
          InkWell(
            onTap: onUpvote,
            borderRadius: BorderRadius.circular(20),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: answer.isUpvoted
                    ? context.colors.accent.withValues(alpha: 0.1)
                    : context.colors.surface2,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: answer.isUpvoted
                      ? context.colors.accent.withValues(alpha: 0.5)
                      : context.colors.border,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    answer.isUpvoted
                        ? Icons.arrow_upward_rounded
                        : Icons.arrow_upward_outlined,
                    size: 15,
                    color: answer.isUpvoted
                        ? context.colors.accent
                        : context.colors.text2,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    answer.upvotes.toString(),
                    style: AppTypography.body3(
                      answer.isUpvoted
                          ? context.colors.accent
                          : context.colors.text2,
                    ).copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
