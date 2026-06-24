import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/fake_status_bar.dart';
import '../widgets/primary_button.dart';


class PhoneVerificationScreen extends StatelessWidget {
  static const route = '/phone';
  const PhoneVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Column(
        children: [
          // Purple curved header
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.headerGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
            ),
            child: const Column(
              children: [
                FakeStatusBar(color: AppColors.white),
                SizedBox(height: 28),
                Text('Ipeya Logo',
                    style: TextStyle(color: AppColors.white, fontSize: 13)),
                SizedBox(height: 10),
                Text('Welcome to Ipeya',
                    style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('See Danger. Share Danger. Save Lives.',
                    style: TextStyle(color: AppColors.white, fontSize: 12)),
                SizedBox(height: 32),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Text('Verify your phone number to continue',
              style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Phone Number*',
                    style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.fieldBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 12),
                      const Text('🇳🇬', style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 6),
                      const Text('+234',
                          style: TextStyle(
                              color: AppColors.textDark,
                              fontWeight: FontWeight.w500)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: '701 442 7364',
                            hintStyle:
                                TextStyle(color: AppColors.textLightGrey),
                            border: InputBorder.none,
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.fingerprint,
                        color: AppColors.buttonPurple, size: 20),
                    label: const Text('Continue with biometrics',
                        style: TextStyle(
                            color: AppColors.textDark,
                            fontWeight: FontWeight.w500)),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text.rich(
            TextSpan(
              text: 'By continuing, you agree to ',
              style: const TextStyle(
                  color: AppColors.textGrey, fontSize: 11),
              children: [
                TextSpan(
                    text: 'Terms',
                    style: TextStyle(
                        color: AppColors.buttonPurple,
                        fontWeight: FontWeight.w600)),
                const TextSpan(text: ' & '),
                TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                        color: AppColors.buttonPurple,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
