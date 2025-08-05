import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pulse_hr_project/core/config/app_color.dart';

import '../../../../core/config/custom_text_style.dart';
import '../../../../core/config/injection_container.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailTextEditingController = TextEditingController();
  final passwordTextEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AuthBloc>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(children: [
            Positioned.fill(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Opacity(
                  opacity: 0.1, // Light transparency
                  child: Image.asset(
                    'assets/images/login_logo.PNG',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              child: BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("Login successful: ${state.userId}")),
                    );
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.error)),
                    );
                  }
                },
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset(
                            'assets/images/login_logo.PNG',
                            // Replace with your actual logo asset
                            height: 100.h,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        CustomTextStyle.extraBold(
                            text: "Login",
                            fontSize: 20.sp,
                            color: AppColors.textPrimary),
                        SizedBox(height: 10.h),
                        _buildTextField(
                            hintText: "Email",
                            icon: Icons.email_outlined,
                            controller: emailTextEditingController),
                        SizedBox(height: 10.h),
                        _buildTextField(
                            hintText: "Password",
                            icon: Icons.lock_outline,
                            obscureText: true,
                            suffixIcon: Icons.visibility_off_outlined,
                            controller: passwordTextEditingController),
                        SizedBox(height: 10.h),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              context.read<AuthBloc>().add(AuthLoginRequested(
                                  email: 'admin', password: 'password'));
                            },
                            child: const Text("Login"),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildTextField(
      {required String hintText,
      required IconData icon,
      bool obscureText = false,
      IconData? suffixIcon,
      required TextEditingController controller}) {
    return TextField(
      obscureText: obscureText,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon != null ? Icon(suffixIcon) : null,
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        filled: true,
        fillColor: AppColors.background,
      ),
    );
  }
}
