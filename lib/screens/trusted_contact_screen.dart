import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/fake_status_bar.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';

class TrustedContactScreen extends StatelessWidget {
  static const route = '/trusted-contact';
  const TrustedContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: Column(
          children: [
            const FakeStatusBar(),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 0, 0),
                child: GestureDetector(
                  onTap: () => Navigator.maybePop(context),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.fieldBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.arrow_back,
                        size: 18, color: AppColors.textDark),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Add Trusted Contact',
                style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Connect with someone you trust. They must\nalready have the Ipeya app installed.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textGrey, fontSize: 12),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  _stepCard(
                    title: 'Step 1: Get Pairing Code',
                    body:
                        'Ask your trusted contact to generate a pairing code from their SOS screen.',
                    inner:
                        'Share how to get pairing code with your trusted contact',
                  ),
                  const SizedBox(height: 16),
                  _stepCard(
                    title: 'Step 2: Enter Code',
                    inner: 'Enter Pairing Number',
                  ),
                  const SizedBox(height: 16),
                  _stepCard(
                    title: 'Step 3: Confirm Connection',
                    body:
                        'A notification will be sent to your trusted contact. They can approve anytime later.',
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Buzz & Continue',
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const HomeScreen()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepCard({required String title, String? body, String? inner}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightPurpleCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: AppColors.primaryPurpleDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w700)),
          if (body != null) ...[
            const SizedBox(height: 6),
            Text(body,
                style: const TextStyle(
                    color: AppColors.textGrey, fontSize: 12)),
          ],
          if (inner != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(inner,
                  style: const TextStyle(
                      color: AppColors.textLightGrey, fontSize: 12)),
            ),
          ],
        ],
      ),
    );
  }
}
