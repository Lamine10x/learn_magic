import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class CoursePlayerScreen extends StatelessWidget {
  final String title;
  final String? imagePath;

  const CoursePlayerScreen({super.key, required this.title, this.imagePath});

  static const _comments = [
    {'text': 'Merci pour le cour c\'est compréhensif.', 'author': 'Marie', 'time': '2m ago'},
    {'text': 'La meilleure vidéo d\'explication sur ce thème.', 'author': 'Lamine', 'time': '5m ago'},
    {'text': 'Des minutes de pur plaisir...', 'author': 'Diddy', 'time': '8m ago'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildVideoSection(context),
          Expanded(child: _buildCommentsList()),
          _buildCommentInput(),
        ],
      ),
    );
  }

  Widget _buildVideoSection(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.42,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A0D2A), AppColors.background],
        ),
      ),
      child: Stack(
        children: [
          // Image de fond du cours
          if (imagePath != null)
            Positioned.fill(
              child: Image.asset(imagePath!, fit: BoxFit.cover,
                  errorBuilder: (_, e, st) => const SizedBox()),
            )
          else
            const Center(child: Icon(Icons.account_balance_rounded, size: 120, color: Color(0x22FFFFFF))),
          // Dégradé
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withValues(alpha: 0.3), Colors.black.withValues(alpha: 0.8)],
                ),
              ),
            ),
          ),
          // Top bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.white, size: 18),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.share_rounded, color: AppColors.white, size: 14),
                        const SizedBox(width: 4),
                        Text('Share', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Title + controls
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.white)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _controlBtn(Icons.fast_rewind_rounded),
                      const SizedBox(width: 24),
                      Container(
                        width: 48, height: 48,
                        decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                        child: const Icon(Icons.pause_rounded, color: AppColors.background, size: 28),
                      ),
                      const SizedBox(width: 24),
                      _controlBtn(Icons.fast_forward_rounded),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text('3:34', style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey)),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          height: 3,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: const LinearGradient(
                              colors: [AppColors.white, AppColors.greyDark],
                              stops: [0.088, 0.088],
                            ),
                          ),
                        ),
                      ),
                      Text('40:00', style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _controlBtn(IconData icon) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), shape: BoxShape.circle),
      child: Icon(icon, color: AppColors.white, size: 22),
    );
  }

  Widget _buildCommentsList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      itemCount: _comments.length,
      itemBuilder: (context, i) {
        final c = _comments[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: i == 0 ? AppColors.purple.withValues(alpha: 0.15) : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(c['text']!, style: GoogleFonts.inter(fontSize: 14, color: AppColors.white, height: 1.5)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(c['author']!, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.grey)),
                  const Spacer(),
                  Text(c['time']!, style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      color: AppColors.surface,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(color: AppColors.greyDark, borderRadius: BorderRadius.circular(50)),
              alignment: Alignment.centerLeft,
              child: Text('Add a comment...', style: GoogleFonts.inter(fontSize: 14, color: AppColors.grey)),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(color: AppColors.pink, shape: BoxShape.circle),
            child: const Icon(Icons.send_rounded, color: AppColors.white, size: 18),
          ),
        ],
      ),
    );
  }
}
