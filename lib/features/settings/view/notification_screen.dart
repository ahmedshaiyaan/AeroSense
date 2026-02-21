import 'dart:ui';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _healthReminder = true;
  bool _breathingReminder = true;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          /// White base
          Container(color: const Color(0xFFFFFFFF)),

          /// Same blurred circles as login
          Positioned(top: -120, left: -100, child: _buildBlurredCircle(size: 300)),
          Positioned(top: 150, right: -100, child: _buildBlurredCircle(size: 240)),
          Positioned(bottom: 100, left: -80, child: _buildBlurredCircle(size: 250)),
          Positioned(bottom: -100, right: -60, child: _buildBlurredCircle(size: 300)),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: 10),
              child: Column(
                children: [
                  /// =======================
                  /// HEADER
                  /// =======================
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Color(0xFF0F1D2E)),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            "Notifications",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F1D2E),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// =======================
                  /// TOGGLES
                  /// =======================
                  _notificationToggleTile(
                    icon: Icons.notifications_active_outlined,
                    title: "Health Reminder",
                    subtitle: "Get reminders for health tracking & prevention.",
                    value: _healthReminder,
                    onChanged: (val) {
                      setState(() => _healthReminder = val);
                    },
                  ),

                  const SizedBox(height: 16),

                  _notificationToggleTile(
                    icon: Icons.air,
                    title: "Breathing Exercise Reminder",
                    subtitle: "Get daily reminders to complete breathing sessions.",
                    value: _breathingReminder,
                    onChanged: (val) {
                      setState(() => _breathingReminder = val);
                    },
                  ),

                  const Spacer(),

                  /// NOTE (optional)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      "More notification options will be added later.",
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Toggle tile widget
  Widget _notificationToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          /// Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF112E76)),
          ),

          const SizedBox(width: 12),

          /// Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C3E50),
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Colors.black54,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),

          /// Switch
          Switch(
            value: value,
            activeColor: const Color(0xFF112E76),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  /// Same blurred circle widget like login
  static Widget _buildBlurredCircle({double size = 260}) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
      child: Opacity(
        opacity: 0.45,
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: Color(0xFF1D85E6),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
