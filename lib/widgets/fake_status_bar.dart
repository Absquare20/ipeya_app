import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Mimics the iOS-style status bar (9:41 + signal/wifi/battery).
class FakeStatusBar extends StatelessWidget {
  final Color color;
  const FakeStatusBar({super.key, this.color = AppColors.textDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('9:41',
              style: TextStyle(
                  color: color, fontWeight: FontWeight.w600, fontSize: 14)),
          Row(
            children: [
              Icon(Icons.signal_cellular_alt, size: 16, color: color),
              const SizedBox(width: 5),
              Icon(Icons.wifi, size: 16, color: color),
              const SizedBox(width: 5),
              Icon(Icons.battery_full, size: 18, color: color),
            ],
          ),
        ],
      ),
    );
  }
}
