import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  static const _dayNames = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  static const _classes = [
    {'title': 'Modern Art History', 'tag': 'Art', 'color': AppColors.green, 'start': '09:00', 'end': '10:30', 'instructor': 'Dr. Maria Santos', 'icon': Icons.palette_rounded},
    {'title': 'Introduction to Biology', 'tag': 'Science', 'color': AppColors.pink, 'start': '11:00', 'end': '12:30', 'instructor': 'Prof. James Lee', 'icon': Icons.biotech_rounded},
    {'title': 'Space Exploration', 'tag': 'Astronomy', 'color': AppColors.purple, 'start': '14:00', 'end': '15:30', 'instructor': 'Dr. Anna Weber', 'icon': Icons.rocket_launch_rounded},
    {'title': 'Basic English', 'tag': 'Languages', 'color': Color(0xFFE8A838), 'start': '16:00', 'end': '17:00', 'instructor': 'Ms. Clara Petit', 'icon': Icons.translate_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = now.weekday - 1;
    final startOfWeek = now.subtract(Duration(days: today));

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Text('My Schedule',
                  style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.white)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Text('${_monthName(now.month)} ${now.year}',
                  style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey)),
            ),
            // Week row
            SizedBox(
              height: 72,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 7,
                itemBuilder: (context, i) {
                  final day = startOfWeek.add(Duration(days: i));
                  final isToday = i == today;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 48,
                    decoration: BoxDecoration(
                      color: isToday ? AppColors.pink : AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_dayNames[i],
                            style: GoogleFonts.inter(fontSize: 12, color: isToday ? AppColors.white : AppColors.grey)),
                        const SizedBox(height: 4),
                        Text('${day.day}',
                            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white)),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _classes.length,
                itemBuilder: (context, i) => _buildCard(_classes[i], i),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(Map<String, Object> cls, int index) {
    final color = cls['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 52,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(cls['start'] as String,
                    style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.white)),
                const SizedBox(height: 4),
                Text(cls['end'] as String,
                    style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            children: [
              Container(
                width: 12, height: 12,
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
              if (index < _classes.length - 1)
                Container(width: 2, height: 80, color: AppColors.greyDark),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border(left: BorderSide(color: color, width: 3)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(cls['tag'] as String,
                              style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
                        ),
                        const SizedBox(height: 6),
                        Text(cls['title'] as String,
                            style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.white)),
                        const SizedBox(height: 4),
                        Text(cls['instructor'] as String,
                            style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey)),
                      ],
                    ),
                  ),
                  Container(
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(cls['icon'] as IconData, color: color, size: 22),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _monthName(int month) {
    const months = ['January', 'February', 'March', 'April', 'May', 'June',
        'July', 'August', 'September', 'October', 'November', 'December'];
    return months[month - 1];
  }
}
