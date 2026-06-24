import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/fake_status_bar.dart';

class HomeScreen extends StatefulWidget {
  static const route = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedEmergency = 0;
  final List<Map<String, dynamic>> _emergencyTypes = [
    {'label': 'Robbery', 'icon': Icons.shield_outlined},
    {'label': 'Kidnapping', 'icon': Icons.person_outline},
    {'label': 'Assault', 'icon': Icons.warning_amber_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBg,
      body: SafeArea(
        child: Column(
          children: [
            const FakeStatusBar(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                children: [
                  _header(),
                  const SizedBox(height: 16),
                  _locationBar(),
                  const SizedBox(height: 24),
                  _sosButton(),
                  const SizedBox(height: 28),
                  _emergencyType(),
                  const SizedBox(height: 24),
                  _quickActions(),
                  const SizedBox(height: 24),
                  _nearbyAlerts(),
                ],
              ),
            ),
            _bottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: AppColors.avatarPurple,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person,
              color: AppColors.buttonPurple, size: 24),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good evening,',
                style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
            Text('Hi, Ability',
                style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.fieldBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
                Navigator.canPop(context) ? Icons.arrow_back : Icons.refresh,
                color: AppColors.buttonPurple,
                size: 20),
          ),
        ),
      ],
    );
  }

  Widget _locationBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on,
              color: AppColors.alertRed, size: 18),
          const SizedBox(width: 8),
          const Text('Yaba, Lagos',
              style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w500)),
          const Spacer(),
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
                color: AppColors.statusGreen, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          const Text('GPS',
              style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
          const SizedBox(width: 12),
          const Icon(Icons.network_cell,
              color: AppColors.buttonPurple, size: 16),
          const SizedBox(width: 3),
          const Text('5G',
              style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _sosButton() {
    return Center(
      child: SizedBox(
        width: 240,
        height: 240,
        child: Stack(
          alignment: Alignment.center,
          children: [
            _ring(240, AppColors.sosRing1),
            _ring(195, AppColors.sosRing2),
            _ring(150, AppColors.sosRing3),
            Container(
              width: 118,
              height: 118,
              decoration: const BoxDecoration(
                color: AppColors.sosCore,
                shape: BoxShape.circle,
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('PRESS & HOLD',
                      style: TextStyle(
                          color: AppColors.white,
                          fontSize: 8,
                          letterSpacing: 0.5)),
                  SizedBox(height: 2),
                  Text('SOS',
                      style: TextStyle(
                          color: AppColors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 2),
                  Text('3s to trigger',
                      style:
                          TextStyle(color: AppColors.white, fontSize: 8)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ring(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _emergencyType() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Emergency type',
                style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
            const Text('Select one',
                style: TextStyle(color: AppColors.textGrey, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(_emergencyTypes.length, (i) {
            final selected = i == _selectedEmergency;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _selectedEmergency = i),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.chipPurple
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: selected
                            ? AppColors.buttonPurple
                            : AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Icon(_emergencyTypes[i]['icon'],
                          size: 15,
                          color: selected
                              ? AppColors.buttonPurple
                              : AppColors.textGrey),
                      const SizedBox(width: 6),
                      Text(_emergencyTypes[i]['label'],
                          style: TextStyle(
                              color: selected
                                  ? AppColors.buttonPurple
                                  : AppColors.textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _quickActions() {
    final actions = [
      {'label': 'Report Incident', 'icon': Icons.description_outlined},
      {'label': 'Safety Map', 'icon': Icons.map_outlined},
      {'label': 'Nearby Help', 'icon': Icons.groups_outlined},
      {'label': 'Contact', 'icon': Icons.person_outline},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick actions',
            style: TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: actions.map((a) {
            return Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.quickActionBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(a['icon'] as IconData,
                      color: AppColors.buttonPurple, size: 24),
                ),
                const SizedBox(height: 6),
                Text(a['label'] as String,
                    style: const TextStyle(
                        color: AppColors.textGrey, fontSize: 10)),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _nearbyAlerts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Nearby alerts',
                style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
            const Text('See all',
                style: TextStyle(color: AppColors.textGrey, fontSize: 11)),
          ],
        ),
        const SizedBox(height: 12),
        _alertTile(
          icon: Icons.warning_amber_rounded,
          iconBg: AppColors.alertRedBg,
          iconColor: AppColors.alertRed,
          title: 'Robbery reported',
          sub: '0.4 km away · 5m ago',
        ),
        const SizedBox(height: 10),
        _alertTile(
          icon: Icons.warning_amber_rounded,
          iconBg: AppColors.alertRedBg,
          iconColor: AppColors.alertRed,
          title: 'Road accident',
          sub: '1.2 km away · 22m ago',
        ),
        const SizedBox(height: 10),
        _alertTile(
          icon: Icons.warning_amber_rounded,
          iconBg: AppColors.alertOrangeBg,
          iconColor: AppColors.alertOrange,
          title: 'Community patrol active',
          sub: '0.8 km away · 1h ago',
        ),
      ],
    );
  }

  Widget _alertTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String sub,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: iconBg, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(sub,
                  style: const TextStyle(
                      color: AppColors.textGrey, fontSize: 11)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.check_circle,
              color: AppColors.statusGreen, size: 18),
        ],
      ),
    );
  }

  Widget _bottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(40, 0, 40, 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: AppColors.chipPurple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.home, color: AppColors.buttonPurple, size: 18),
                SizedBox(width: 5),
                Text('Home',
                    style: TextStyle(
                        color: AppColors.buttonPurple,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const Icon(Icons.shield_outlined,
              color: AppColors.textGrey, size: 22),
          const Icon(Icons.map_outlined,
              color: AppColors.textGrey, size: 22),
          const Icon(Icons.groups_outlined,
              color: AppColors.textGrey, size: 22),
          const Icon(Icons.person_outline,
              color: AppColors.textGrey, size: 22),
        ],
      ),
    );
  }
}
