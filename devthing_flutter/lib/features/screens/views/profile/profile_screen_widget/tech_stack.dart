import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:flutter/material.dart';

class TechStack extends StatelessWidget {
  const TechStack({
    super.key,
    required this.currentUser,
  });

  final User currentUser;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children:
              (currentUser.techStacks)
                  .asMap()
                  .entries
                  .map((entry) {
                    final index = entry.key;
                    final tag = entry.value;
    
                    final color =
                        AppColors.tagColors[index %
                            AppColors.tagColors.length];
    
                    final bgColor =
                        AppColors.tagBgColors[index %
                            AppColors.tagBgColors.length];
    
                    return Padding(
                      padding: const EdgeInsets.only(
                        right: 8,
                      ),
                      child: Chip(
                        backgroundColor: bgColor,
                        side: BorderSide(color: bgColor),
                        label: Text(
                          tag,
                          style: AppTypography.body2(color),
                        ),
                      ),
                    );
                  })
                  .toList(),
        ),
      ),
    );
  }
}