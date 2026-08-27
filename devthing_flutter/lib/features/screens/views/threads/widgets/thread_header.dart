import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/user_tap_target.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:flutter/material.dart';

class ThreadHeader extends StatelessWidget {
  const ThreadHeader({
    super.key,
    required this.card,
    required this.isOwner,
    required this.onEdit,
    required this.onDelete,
  });

  final QuestionModel card;
  final bool isOwner;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UserTapTarget(
          userId: card.user.id,
          child: CircleAvatar(
            radius: 22,
            backgroundColor: card.user.fullName.avatarBgColor,
            child: Text(
              card.user.username.initials,
              style: AppTypography.body1(card.user.fullName.avatarTextColor)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UserTapTarget(
                userId: card.user.id,
                child: Text(
                  card.user.username,
                  style: AppTypography.body1(context.colors.text1)
                      .copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Text(
                card.createdAt.timeAgo,
                style: AppTypography.body3(context.colors.text2),
              ),
            ],
          ),
        ),
        if (isOwner)
          _MoreMenu(onEdit: onEdit, onDelete: onDelete)
        else
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.share_outlined,
                size: 20, color: context.colors.text2),
          ),
      ],
    );
  }
}

class _MoreMenu extends StatelessWidget {
  const _MoreMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_horiz_rounded, color: context.colors.text2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      onSelected: (value) {
        if (value == 'edit') onEdit();
        if (value == 'delete') onDelete();
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 18, color: context.colors.text2),
              const SizedBox(width: 10),
              const Text('Edit'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete_outline_rounded,
                  size: 18, color: AppColors.error),
              const SizedBox(width: 10),
              Text('Delete', style: TextStyle(color: AppColors.error)),
            ],
          ),
        ),
      ],
    );
  }
}