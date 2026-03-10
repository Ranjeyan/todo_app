import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../theme/app_theme.dart';
import '../../widgets/shared_widgets.dart';
import 'auth_controller.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: Get.back,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Create account',
                    style: TextStyle(
                      fontFamily: 'Syne',
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Join TODO and start being productive',
                    style: TextStyle(
                        color: AppTheme.textMuted, fontSize: 14),
                  ),

                  const SizedBox(height: 36),

                  Form(
                    key: controller.registerFormKey,
                    child: Column(
                      children: [
                        AppTextField(
                          controller: controller.nameController,
                          label: 'Full Name',
                          hint: 'John Doe',
                          validator: controller.validateName,
                          autofocus: true,
                        ),
                        const SizedBox(height: 18),
                        AppTextField(
                          controller: controller.emailController,
                          label: 'Email',
                          hint: 'you@example.com',
                          keyboardType: TextInputType.emailAddress,
                          validator: controller.validateEmail,
                        ),
                        const SizedBox(height: 18),
                        Obx(() => AppTextField(
                              controller: controller.passwordController,
                              label: 'Password',
                              hint: '••••••••',
                              obscureText:
                                  !controller.isPasswordVisible.value,
                              validator: controller.validatePassword,
                              suffixIcon: IconButton(
                                onPressed:
                                    controller.togglePasswordVisibility,
                                icon: Icon(
                                  controller.isPasswordVisible.value
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: AppTheme.textMuted,
                                  size: 20,
                                ),
                              ),
                            )),
                        const SizedBox(height: 18),
                        Obx(() => AppTextField(
                              controller:
                                  controller.confirmPasswordController,
                              label: 'Confirm Password',
                              hint: '••••••••',
                              obscureText:
                                  !controller.isConfirmPasswordVisible.value,
                              textInputAction: TextInputAction.done,
                              onEditingComplete: controller.signUp,
                              validator: controller.validateConfirmPassword,
                              suffixIcon: IconButton(
                                onPressed: controller
                                    .toggleConfirmPasswordVisibility,
                                icon: Icon(
                                  controller.isConfirmPasswordVisible.value
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: AppTheme.textMuted,
                                  size: 20,
                                ),
                              ),
                            )),
                      ],
                    ),
                  ),

                  Obx(() => controller.errorMessage.value.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child:
                              ErrorBanner(message: controller.errorMessage.value),
                        )
                      : const SizedBox.shrink()),

                  const SizedBox(height: 28),

                  Obx(() => SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : controller.signUp,
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppTheme.bg,
                                  ),
                                )
                              : const Text('Create Account'),
                        ),
                      )),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
