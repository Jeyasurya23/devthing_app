import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/profile_circle.dart';
import 'package:devthing/features/auth/views/widgets/authfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  bool _loading = false;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController stackController = TextEditingController();
  final List<String> stacks = [];

  @override
  void initState() {
    super.initState();

    final user = ref.read(currentUserProvider)!;

    fullNameController.text = user.fullName;
    descriptionController.text = user.description;

    stacks.addAll(user.techStacks);
  }

  @override
  void dispose() {
    super.dispose();
    fullNameController.dispose();
    descriptionController.dispose();
    stackController.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    if (stacks.isEmpty) {
      context.showSnack(AppStrings.profileWarningMessage, isError: true);
      return;
    }

    setState(() {
      _loading = true;
    });

    final currentUser = ref.read(currentUserProvider);

    final updatedUser = currentUser?.copyWith(
      fullName: fullNameController.text.trim(),
      description: descriptionController.text.trim(),
      techStacks: List<String>.from(stacks),
    );

    if (updatedUser == null) {
      setState(() {
        _loading = false;
      });
      return;
    }

    await ref
        .read(authControllerProvider.notifier)
        .updateProfile(
          updatedUser,
          onSuccess: () {

            if (!mounted) return;

            setState(() {
              _loading = false;
            });

            context.showSnack(AppStrings.profileSuccessMessage);

            context.pop();
          },
          onFailure: (message) {

            if (!mounted) return;

            setState(() {
              _loading = false;
            });

            context.showSnack("Failed to update your profile. Please try again.", isError: true);
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.editProfile,
          style: AppTypography.heading2(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 12.0,
              horizontal: 18.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: ProfileCircle(currentUser: user, radius: 75)),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: AppStrings.fullName,
                    hintText: AppStrings.fullNameHint,
                    controller: fullNameController,
                    validator: Validators.fullName,
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 20),
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.description,
                    style: AppTypography.body1(context.colors.text2),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: descriptionController,
                    validator: (v) => Validators.required(v),
                    textInputAction: TextInputAction.next,
                    maxLines: 4,
                    maxLength: 300,
                    decoration: InputDecoration(
                      hintText: AppStrings.descriptionContent,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.techStack,
                    style: AppTypography.body1(context.colors.text2),
                  ),
                  const SizedBox(height: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: stackController,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          hintText: AppStrings.techStackHint,
                        ),
                        onFieldSubmitted: (value) {
                          final stack = value.trim().toUpperCase();

                          if (stack.isNotEmpty && !stacks.contains(stack)) {
                            setState(() {
                              stacks.add(stack);
                            });
                          }

                          stackController.clear();
                        },
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(stacks.length, (index) {
                          final stack = stacks[index];

                          final color = AppColors
                              .tagColors[index % AppColors.tagColors.length];

                          final bgColor =
                              AppColors.tagBgColors[index %
                                  AppColors.tagBgColors.length];

                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: bgColor, width: 2),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(stack, style: AppTypography.body2(color)),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      stacks.removeAt(index);
                                    });
                                  },
                                  child: Icon(
                                    Icons.close,
                                    size: 16,
                                    color: color,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          text: _loading ? "Saving..." : AppStrings.save,
                          onPressed: _loading ? null : _saveProfile,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
