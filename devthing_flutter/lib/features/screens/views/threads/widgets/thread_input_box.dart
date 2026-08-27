import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class ThreadInputBox extends StatelessWidget {
  const ThreadInputBox({
    super.key,
    required this.commentController,
    required this.isPosting,
    required this.onSend,
  });

  final TextEditingController commentController;
  final bool isPosting;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: context.colors.bg,
        border: Border(top: BorderSide(color: context.colors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: commentController,
              minLines: 1,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: AppStrings.writeAnAnswer,
                filled: true,
                fillColor: context.colors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: isPosting ? null : onSend,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: context.colors.accent,
                shape: BoxShape.circle,
              ),
              child: isPosting
                  ? const Padding(
                      padding: EdgeInsets.all(11),
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Icon(Icons.arrow_upward_rounded, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}