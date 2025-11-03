import 'package:flutter/material.dart';

import '../controllers/login_controller.dart';

/// Giriş formu widget'ı - Angular'daki form gibi
/// Kullanıcı giriş bilgilerini toplar ve doğrular
class LoginFormWidget extends StatelessWidget {
  final LoginController controller;
  final bool isLoading;

  const LoginFormWidget({
    super.key,
    required this.controller,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1.5,
        ),
        // boxShadow: [
        //   BoxShadow(
        //     color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.3), 
        //     blurRadius: 20,
        //     offset: const Offset(0, 8),
        //   ),
        //   BoxShadow(
        //     color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.1),
        //     blurRadius: 5,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Email/Username input field
          _buildEmailField(),

          const SizedBox(height: 20),

          // Password input field
          _buildPasswordField(),

          const SizedBox(height: 16),

          // Forgot password link
          _buildForgotPasswordLink(),

          const SizedBox(height: 24),

          // Login button
          _buildLoginButton(context),

          const SizedBox(height: 16),

          // Google Login button
          // _buildGoogleLoginButton(),

          const SizedBox(height: 24),

          // Additional options
          _buildAdditionalOptions(context),
        ],
      ),
    );
  }

  /// Email/Username input field - Angular'daki username field gibi
  Widget _buildEmailField() {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              onChanged: controller.updateUsername,
              enabled: !isLoading,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: 'البريد الإلكتروني',
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 16,
                ),
                prefixIcon: Icon(
                  Icons.email_outlined,
                  color: Colors.white.withOpacity(0.8),
                  size: 20,
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.onPrimary,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.red,
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
              onFieldSubmitted: (value) {
                // Enter tuşuna basıldığında password field'a geç
                FocusScope.of(context).nextFocus();
              },
            ),
            if (controller.usernameError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8, left: 16),
                child: Text(
                  controller.usernameError,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  /// Password input field - Angular'daki password field gibi
  Widget _buildPasswordField() {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              onChanged: controller.updatePassword,
              enabled: !isLoading,
              obscureText: !controller.showPassword,
              textInputAction: TextInputAction.done,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: 'كلمة المرور',
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 16,
                ),
                prefixIcon: Icon(
                  Icons.lock_outline,
                  color: Colors.white.withOpacity(0.8),
                  size: 20,
                ),
                suffixIcon: GestureDetector(
                  onTap: controller.togglePasswordVisibility,
                  child: Icon(
                    controller.showPassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.white.withOpacity(0.8),
                    size: 20,
                  ),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                 enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.onPrimary,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.red,
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
              onFieldSubmitted: (value) {
                // Enter tuşuna basıldığında giriş yap
                if (!isLoading) {
                  controller.login();
                }
              },
            ),
            if (controller.passwordError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8, left: 16),
                child: Text(
                  controller.passwordError,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  /// Forgot password link - Angular'daki forgot password link gibi
  Widget _buildForgotPasswordLink() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: isLoading ? null : controller.forgotPassword,
        child: Text(
          'هل نسيت كلمة المرور؟',
          style: TextStyle(
            color: isLoading ? Colors.white.withOpacity(0.5) : Colors.white,
            fontSize: 14,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  /// Login button - Angular'daki login button gibi
  Widget _buildLoginButton(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : controller.login,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              const Color(0xFFF5F5DC), // Beige - لون بيج فاتح مثل الصورة
          foregroundColor:
              const Color(0xFF0C4B3C), // Dark green text - لون أخضر داكن للنص
          elevation: 4,
          shadowColor: Colors.black.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          disabledBackgroundColor: const Color(0xFFF5F5DC).withOpacity(0.7),
          disabledForegroundColor: const Color(0xFF0C4B3C).withOpacity(0.7),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                'تسجيل الدخول',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  /// Google Login button
  Widget _buildGoogleLoginButton() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : _handleGoogleLogin,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor:
              const Color(0xFF0C4B3C), // Dark green text - لون أخضر داكن للنص
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: const Color(0xFF4F9A8A)
                  .withOpacity(0.5), // Light green border - حدود أخضر فاتح
              width: 1,
            ),
          ),
          disabledBackgroundColor: Colors.white.withOpacity(0.7),
          disabledForegroundColor: const Color(0xFF0C4B3C).withOpacity(0.7),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google Logo
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(
                  color: Colors.grey.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: const Center(
                child: Text(
                  'G',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4285F4), // Google Blue
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'تسجيل الدخول باستخدام Google',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Handle Google login - placeholder for now
  void _handleGoogleLogin() {
    // TODO: Implement Google login integration
    print('Google login clicked - Integration will be added later');
  }

  /// Additional options section
  Widget _buildAdditionalOptions(BuildContext context) {
    return Column(
      children: [
        // Hesap oluşturma linki
        GestureDetector(
          onTap: () {
            // Hesap oluşturma sayfasına yönlendir
            // TODO: Get.toNamed(AppRoutes.register) kullanılacak
            Navigator.of(context).pushNamed('/register');
          },
          child: Text(
            'لا تمتلك حساباً؟ إنشاء حساب',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              decoration: TextDecoration.underline,
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Misafir olarak devam etme
        GestureDetector(
          onTap: () {
            // Misafir modunda devam et
            controller.continueAsGuest();
          },
          child: Text(
            'المتابعة دون تسجيل الدخول',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.8),
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
