import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../theme/app_theme.dart';
import 'course_player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _filters = ['New', 'Popular', 'Technology', 'Art', 'Science'];

  static const _featured = [
    {'title': 'Space Guide', 'sub': 'Astronomy', 'image': 'assets/images/space.jpg', 'bg': Color(0xFF0D1B2A)},
    {'title': 'Biology Course', 'sub': 'Life Sciences', 'image': 'assets/images/biology.jpg', 'bg': Color(0xFF0A2015)},
    {'title': 'Renaissance Era', 'sub': 'History of Art', 'image': 'assets/images/renaissance.jpg', 'bg': Color(0xFF1A0D2A)},
  ];

  static const _myCourses = [
    {'title': 'Modern Art', 'tag': 'History of art', 'image': 'assets/images/modern_art.jpg', 'duration': '12 / 25 hours', 'progress': 0.48, 'color': AppColors.green},
    {'title': 'Small talk', 'tag': 'Basic English', 'image': 'assets/images/small_talk.jpg', 'duration': '30 / 72 hours', 'progress': 0.42, 'color': AppColors.pink},
    {'title': 'Space Science', 'tag': 'Astronomy', 'image': 'assets/images/space_science.jpg', 'duration': '8 / 20 hours', 'progress': 0.40, 'color': AppColors.purple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          children: [
            _buildHeader(),
            _buildFilters(),
            _buildFeaturedSection(context),
            _buildMyClasses(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: AppColors.greyDark, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.search_rounded, color: AppColors.grey, size: 22),
          ),
          const Spacer(),
          Text('LearnMagic', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.white)),
          const Spacer(),
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [AppColors.pink, AppColors.purple]),
            ),
            child: const Icon(Icons.person, color: AppColors.white, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 56,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        itemCount: _filters.length,
        itemBuilder: (context, i) {
          final isActive = i == 1;
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            decoration: BoxDecoration(
              color: isActive ? AppColors.white : AppColors.greyDark,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              _filters[i],
              style: GoogleFonts.inter(
                fontSize: 14, fontWeight: FontWeight.w600,
                color: isActive ? AppColors.background : AppColors.grey,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedSection(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _featured.length,
        itemBuilder: (context, i) {
          final course = _featured[i];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CoursePlayerScreen(
                title: course['title'] as String,
                imagePath: course['image'] as String,
              )),
            ),
            child: Container(
              width: 220,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: course['bg'] as Color,
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                children: [
                  // Image de fond
                  Positioned.fill(
                    child: Image.asset(
                      course['image'] as String,
                      fit: BoxFit.cover,
                      errorBuilder: (_, e, st) => const SizedBox(),
                    ),
                  ),
                  // Dégradé pour lisibilité du texte
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.75),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Contenu
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(course['sub'] as String,
                              style: GoogleFonts.inter(fontSize: 11, color: AppColors.white)),
                        ),
                        const Spacer(),
                        Text(course['title'] as String,
                            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.white)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(50)),
                          child: Text('Watch now',
                              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.background)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMyClasses() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Your classes', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white)),
              Text('View all', style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey)),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _myCourses.length,
              itemBuilder: (context, i) {
                final course = _myCourses[i];
                final color = course['color'] as Color;
                return Container(
                  width: 170,
                  margin: const EdgeInsets.only(right: 14),
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
                  clipBehavior: Clip.hardEdge,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image miniature
                      SizedBox(
                        height: 52,
                        width: double.infinity,
                        child: Image.asset(
                          course['image'] as String,
                          fit: BoxFit.cover,
                          errorBuilder: (_, e, st) => Container(color: AppColors.greyDark),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(course['title'] as String,
                                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.white)),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(course['tag'] as String,
                                  style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
                            ),
                            const SizedBox(height: 6),
                            LinearPercentIndicator(
                              padding: EdgeInsets.zero,
                              lineHeight: 4,
                              percent: course['progress'] as double,
                              backgroundColor: AppColors.greyDark,
                              progressColor: color,
                              barRadius: const Radius.circular(4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
