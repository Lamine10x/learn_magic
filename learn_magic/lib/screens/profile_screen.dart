import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          children: [
            _buildHeader(),
            _buildStats(),
            _buildWeeklyActivity(),
            _buildAchievements(),
            _buildOverallProgress(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      child: Column(
        children: [
          Container(
            width: 88, height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.pink, AppColors.purple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: AppColors.white, width: 3),
            ),
            child: const Icon(Icons.person, color: AppColors.white, size: 44),
          ),
          const SizedBox(height: 14),
          Text('Lamine Touré',
              style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.white)),
          const SizedBox(height: 4),
          Text('Curious learner  •  Member since 2024',
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: ['Science', 'Technology', 'Art'].map((tag) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.purple.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: AppColors.purple.withValues(alpha: 0.4)),
              ),
              child: Text(tag, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.purple)),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Row(
        children: [
          _statCard('12', 'Courses', AppColors.pink),
          const SizedBox(width: 12),
          _statCard('248h', 'Learned', AppColors.green),
          const SizedBox(width: 12),
          _statCard('7', 'Streak', AppColors.purple),
        ],
      ),
    );
  }

  Widget _statCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 2),
            Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklyActivity() {
    final days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
    final values = [0.8, 0.5, 1.0, 0.6, 0.3, 0.9, 0.4];
    final today = DateTime.now().weekday - 1;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Weekly Activity', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.white)),
                Text('This week', style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey)),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                final isToday = i == today;
                return Column(
                  children: [
                    Container(
                      width: 28,
                      height: 70 * values[i],
                      decoration: BoxDecoration(
                        color: isToday ? AppColors.pink : AppColors.greyDark,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(days[i],
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: isToday ? AppColors.pink : AppColors.grey,
                          fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                        )),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievements() {
    const items = [
      {'label': 'First Course', 'icon': Icons.school_rounded, 'color': AppColors.green, 'unlocked': true},
      {'label': '7 Day Streak', 'icon': Icons.local_fire_department_rounded, 'color': AppColors.pink, 'unlocked': true},
      {'label': 'Night Owl', 'icon': Icons.nightlight_round, 'color': AppColors.purple, 'unlocked': true},
      {'label': 'Top Scorer', 'icon': Icons.emoji_events_rounded, 'color': Color(0xFFE8A838), 'unlocked': false},
      {'label': 'Social Learner', 'icon': Icons.group_rounded, 'color': AppColors.green, 'unlocked': false},
      {'label': 'Explorer', 'icon': Icons.explore_rounded, 'color': AppColors.pink, 'unlocked': false},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Achievements', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white)),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: items.map((a) {
              final color = a['color'] as Color;
              final unlocked = a['unlocked'] as bool;
              return Container(
                decoration: BoxDecoration(
                  color: unlocked ? color.withValues(alpha: 0.15) : AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: unlocked ? color.withValues(alpha: 0.4) : AppColors.greyDark),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(a['icon'] as IconData, color: unlocked ? color : AppColors.greyDark, size: 28),
                    const SizedBox(height: 6),
                    Text(a['label'] as String,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(fontSize: 11, color: unlocked ? AppColors.white : AppColors.greyDark)),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallProgress() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Overall Progress', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                CircularPercentIndicator(
                  radius: 48,
                  lineWidth: 8,
                  percent: 0.68,
                  center: Text('68%', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.white)),
                  progressColor: AppColors.pink,
                  backgroundColor: AppColors.greyDark,
                  circularStrokeCap: CircularStrokeCap.round,
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    children: [
                      _progressRow('Art', 0.8, AppColors.green),
                      const SizedBox(height: 10),
                      _progressRow('Science', 0.55, AppColors.pink),
                      const SizedBox(height: 10),
                      _progressRow('Languages', 0.45, AppColors.purple),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _progressRow(String label, double percent, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey)),
            Text('${(percent * 100).round()}%', style: GoogleFonts.inter(fontSize: 12, color: color, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 4),
        LinearPercentIndicator(
          padding: EdgeInsets.zero,
          lineHeight: 5,
          percent: percent,
          backgroundColor: AppColors.greyDark,
          progressColor: color,
          barRadius: const Radius.circular(4),
        ),
      ],
    );
  }
}
