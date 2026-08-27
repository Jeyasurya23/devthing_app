import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.fullName,
    required this.username,
    required this.createdAt,
    required this.hasAiAnswer,
    required this.title,
    required this.tags,
    required this.answers,
    required this.votes,
    required this.onTap, required this.views,
  });

  final String fullName;
  final String username;
  final String createdAt;
  final bool hasAiAnswer;
  final String title;
  final List<String> tags;
  final int answers;
  final int votes;
  final int views;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          elevation: 1.5,
          color: context.colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CardHeader(
                  fullName: fullName,
                  username: username,
                  createdAt: createdAt,
                  hasAiAnswer: hasAiAnswer,
                ),
                const SizedBox(height: 14),
                _CardTitle(title: title),
                const SizedBox(height: 6),
                _CardTags(tags: tags),
                const SizedBox(height: 10),
                _CardFooter(answers: answers, votes: votes, views: views,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({
    required this.fullName,
    required this.username,
    required this.createdAt,
    required this.hasAiAnswer,
  });

  final String fullName;
  final String username;
  final String createdAt;
  final bool hasAiAnswer;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: fullName.avatarBgColor,
          child: Text(
            username.initials,
            style: AppTypography.heading3(fullName.avatarTextColor),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              username,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              DateTime.parse(createdAt).timeAgo,
              style: AppTypography.body3(context.colors.text2),
            ),
          ],
        ),
        const Spacer(),
        if (hasAiAnswer) _AiBadge(),
      ],
    );
  }
}

class _AiBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: context.colors.accentDim,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: context.colors.accentDim),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome, color: context.colors.accent, size: 18),
          const SizedBox(width: 4),
          Text(
            AppStrings.devAI,
            style: AppTypography.body1(context.colors.accent),
          ),
        ],
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  const _CardTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      overflow: TextOverflow.ellipsis,
      maxLines: 2,
    );
  }
}

class _CardTags extends StatelessWidget {
  const _CardTags({required this.tags});
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerLeft,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tags.asMap().entries.map((entry) {
            final index = entry.key;
            final tag = entry.value;
            final color =
                AppColors.tagColors[index % AppColors.tagColors.length];
            final bgColor =
                AppColors.tagBgColors[index % AppColors.tagBgColors.length];

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Chip(
                backgroundColor: bgColor,
                side: BorderSide(color: bgColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                label: Text(tag, style: AppTypography.body2(color)),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _CardFooter extends StatelessWidget {
  const _CardFooter({required this.answers, required this.votes, required this.views});
  final int answers;
  final int votes;
  final int views;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.forum_outlined, size: 22, color: context.colors.text2),
        const SizedBox(width: 6),
        Text(
          answers.toString(),
          style: TextStyle(color: context.colors.text2, fontSize: 18),
        ),
        const SizedBox(width: 18),
        Icon(
          Icons.arrow_upward_outlined,
          size: 22,
          color: context.colors.text2,
        ),
        const SizedBox(width: 6),
        Text(
          votes.toString(),
          style: TextStyle(color: context.colors.text2, fontSize: 18),
        ),
        const Spacer(),
        Icon(Icons.visibility_outlined, size: 20, color: context.colors.text2),
        const SizedBox(width: 6),
        Text(
          views.toString(),
          style: TextStyle(color: context.colors.text2, fontSize: 16),
        ),
      ],
    );
  }
}
