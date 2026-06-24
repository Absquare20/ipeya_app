import 'package:flutter/material.dart';
import 'theme/app_colors.dart';
import 'screens/phone_verification_screen.dart';
import 'screens/trusted_contact_screen.dart';
import 'screens/home_screen.dart';

void main() => runApp(const IpeyaApp());

class IpeyaApp extends StatelessWidget {
  const IpeyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ipeya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins', // falls back to default if not added
        scaffoldBackgroundColor: Colors.white,
      ),
      // Dev menu is the landing page so you can open any screen directly.
      initialRoute: DevMenuScreen.route,
      routes: {
        DevMenuScreen.route: (_) => const DevMenuScreen(),
        PhoneVerificationScreen.route: (_) => const PhoneVerificationScreen(),
        
        TrustedContactScreen.route: (_) => const TrustedContactScreen(),
        HomeScreen.route: (_) => const HomeScreen(),
      },
    );
  }
}

/// A simple developer index so every screen is reachable in the emulator
/// without having to walk the whole onboarding flow each time.
class DevMenuScreen extends StatelessWidget {
  static const route = '/';
  const DevMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = <_PageEntry>[
      _PageEntry('1 · Home (SOS)', HomeScreen.route, Icons.home_outlined),
      _PageEntry('2 · Trusted Contact', TrustedContactScreen.route,
          Icons.group_add_outlined),
      _PageEntry('3 · Phone Verification', PhoneVerificationScreen.route,
          Icons.phone_iphone),
      
     
    
    ];

    return Scaffold(
      backgroundColor: AppColors.homeBg,
      appBar: AppBar(
        backgroundColor: AppColors.buttonPurple,
        foregroundColor: AppColors.white,
        elevation: 0,
        title: const Text('Ipeya · Screens'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: pages.length + 1,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == 0) {
              return const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Tap a screen to open it. Use the back arrow / system '
                  'back to return here.',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
              );
            }
            final p = pages[index - 1];
            return Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => Navigator.pushNamed(context, p.route),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 18),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.chipPurple,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(p.icon,
                            color: AppColors.buttonPurple, size: 20),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(p.title,
                            style: const TextStyle(
                                color: AppColors.textDark,
                                fontSize: 15,
                                fontWeight: FontWeight.w600)),
                      ),
                      const Icon(Icons.chevron_right,
                          color: AppColors.textGrey),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PageEntry {
  final String title;
  final String route;
  final IconData icon;
  const _PageEntry(this.title, this.route, this.icon);
}
