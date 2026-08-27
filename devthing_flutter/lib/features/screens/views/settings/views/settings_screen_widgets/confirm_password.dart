import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/views/widgets/authfields.dart';
import 'package:flutter/material.dart';

class ConfirmPassword extends StatefulWidget {
  final TextEditingController passwordController;
  final TextEditingController? deleteController;
  final bool? isTrue;
  final String text;
  const ConfirmPassword({
    super.key,
    required this.passwordController,
    required this.text,
    this.deleteController,
    this.isTrue = false,
  });

  @override
  State<ConfirmPassword> createState() => _ConfirmPasswordState();
}

class _ConfirmPasswordState extends State<ConfirmPassword> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.text, style: AppTypography.body1(context.colors.text2)),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthTextField(
                label: AppStrings.password,
                hintText: AppStrings.passwordHint,
                controller: widget.passwordController,
                validator: Validators.required,
                obscureText: obscure,
                prefixIcon: Icons.lock_outline,
                suffixIcon: IconButton(
                  icon: Icon(
                    obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                  onPressed: () {
                    setState(() {
                      obscure = !obscure;
                    });
                  },
                ),
              ),
              if (widget.isTrue == true) ...[
                const SizedBox(height: 16),

                Text(
                  AppStrings.typeDeleteToConfirm,
                  style: AppTypography.body1(context.colors.text2),
                ),

                const SizedBox(height: 6),

                TextFormField(
                  controller: widget.deleteController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppStrings.typeDelete;
                    }

                    if (value.trim() != 'DELETE') {
                      return AppStrings.deleteKeywordMismatch;
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: AppStrings.typeDelete,
                    prefixIcon: const Icon(Icons.text_fields),
                    prefixIconColor: context.colors.text2,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
