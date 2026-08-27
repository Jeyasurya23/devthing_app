import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/mark_as_read_button.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_child_row.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_display_utils.dart';
import 'package:devthing/features/screens/views/notifications/views/widgets/notification_group.dart';
import 'package:flutter/material.dart';

class NotificationTile extends StatefulWidget {
  final NotificationGroup group;
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback onMarkGroupAsRead;
  final void Function(int notificationId) onMarkOneAsRead;

  const NotificationTile({
    super.key,
    required this.group,
    required this.icon,
    required this.onTap,
    required this.onMarkGroupAsRead,
    required this.onMarkOneAsRead,
  });

  @override
  State<NotificationTile> createState() => _NotificationTileState();
}

class _NotificationTileState extends State<NotificationTile> {
  bool _expanded = false;

  void _toggleExpanded() {
    setState(() => _expanded = !_expanded);
  }

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    final isRead = group.isRead;

    return Material(
      color: isRead
          ? Colors.transparent
          : context.colors.accentDim.withValues(alpha: 0.12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: context.colors.accentDim,
                        child: Icon(widget.icon, color: context.colors.accent, size: 20),
                      ),
                      if (group.count > 1)
                        Positioned(
                          right: -2,
                          top: -2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: context.colors.accent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${group.count}',
                              style: TextStyle(
                                color: context.isDark ? Colors.black : Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.displayMessage,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body1(
                            isRead ? context.colors.text2 : context.colors.text1,
                          ).copyWith(
                            fontWeight: isRead ? FontWeight.normal : FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          timeAgo(group.createdAt.toLocal()),
                          style: AppTypography.body3(context.colors.text2),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  if (!isRead)
                    MarkAsReadButton(onTap: widget.onMarkGroupAsRead),

                  if (group.isCollapsible) ...[
                    const SizedBox(width: 4),
                    _ExpandChevron(
                      expanded: _expanded,
                      onTap: _toggleExpanded,
                    ),
                  ] else if (isRead)
                    const SizedBox(width: 32, height: 32),
                ],
              ),
            ),
          ),

          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: !_expanded || !group.isCollapsible
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      children: group.items.map((n) {
                        return NotificationChildRow(
                          notification: n,
                          onTap: widget.onTap,
                          onMarkAsRead: () => widget.onMarkOneAsRead(n.id),
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ExpandChevron extends StatelessWidget {
  final bool expanded;
  final VoidCallback onTap;

  const _ExpandChevron({required this.expanded, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: AnimatedRotation(
            turns: expanded ? 0.5 : 0,
            duration: const Duration(milliseconds: 200),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 22,
              color: context.colors.text2,
            ),
          ),
        ),
      ),
    );
  }
}