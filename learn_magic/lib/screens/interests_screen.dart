import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'main_shell.dart';

class Interest {
  final String label;
  Color color;
  final double fontSize;
  bool selected;

  Interest({
    required this.label,
    required this.color,
    this.fontSize = 14,
    this.selected = false,
  });
}

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  final List<Interest> _interests = [
    Interest(label: 'Languages', color: AppColors.greyDark),
    Interest(label: 'History', color: AppColors.greyDark),
    Interest(label: 'Sport', color: AppColors.greyDark),
    Interest(label: 'Technology', color: AppColors.green, fontSize: 16, selected: true),
    Interest(label: 'Biology', color: AppColors.greyDark),
    Interest(label: 'Medicine', color: AppColors.greyDark),
    Interest(label: 'Art', color: AppColors.greyDark),
    Interest(label: 'Science', color: AppColors.pink, selected: true),
    Interest(label: 'History of art', color: AppColors.greyDark),
    Interest(label: 'Marketing', color: AppColors.greyDark),
    Interest(label: 'IT', color: AppColors.greyDark),
    Interest(label: 'Programming', color: AppColors.greyDark),
    Interest(label: 'Business', color: AppColors.greyDark),
    Interest(label: 'Sociology', color: AppColors.purple, selected: true),
    Interest(label: 'Advertising', color: AppColors.greyDark),
    Interest(label: 'Psychology', color: AppColors.greyDark),
    Interest(label: 'Management', color: AppColors.greyDark),
    Interest(label: 'Design', color: AppColors.greyDark),
  ];

  // Positions relatives pour un look organique
  final List<Offset> _positions = [
    const Offset(0.08, 0.05),
    const Offset(0.42, 0.02),
    const Offset(0.68, 0.06),
    const Offset(0.28, 0.12),
    const Offset(0.62, 0.16),
    const Offset(0.04, 0.22),
    const Offset(0.10, 0.33),
    const Offset(0.28, 0.30),
    const Offset(0.52, 0.28),
    const Offset(0.02, 0.44),
    const Offset(0.34, 0.44),
    const Offset(0.54, 0.42),
    const Offset(0.02, 0.56),
    const Offset(0.26, 0.55),
    const Offset(0.58, 0.54),
    const Offset(0.04, 0.68),
    const Offset(0.32, 0.68),
    const Offset(0.60, 0.67),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle(int index) {
    setState(() {
      final item = _interests[index];
      item.selected = !item.selected;
      if (item.selected) {
        item.color = [AppColors.pink, AppColors.green, AppColors.purple][index % 3];
      } else {
        item.color = AppColors.greyDark;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bubblesHeight = size.height * 0.65;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Choose your\ninterests:',
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                      height: 1.2,
                    ),
                  ),
                  Text(
                    'Step 1 of 2',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: bubblesHeight,
              width: double.infinity,
              child: Stack(
                children: List.generate(_interests.length, (i) {
                  final pos = _positions[i < _positions.length ? i : 0];
                  final item = _interests[i];
                  final delay = i * 0.05;

                  return Positioned(
                    left: pos.dx * (size.width - 140),
                    top: pos.dy * bubblesHeight,
                    child: AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        final t = Curves.easeOut.transform(
                          ((_controller.value - delay).clamp(0.0, 1.0) /
                                  (1.0 - delay))
                              .clamp(0.0, 1.0),
                        );
                        return Opacity(
                          opacity: t,
                          child: Transform.translate(
                            offset: Offset(0, 20 * (1 - t)),
                            child: child,
                          ),
                        );
                      },
                      child: GestureDetector(
                        onTap: () => _toggle(i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: item.color,
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: item.selected
                                ? [
                                    BoxShadow(
                                      color: item.color.withValues(alpha: 0.4),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    )
                                  ]
                                : [],
                          ),
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: GoogleFonts.inter(
                              fontSize: item.fontSize,
                              fontWeight: item.selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: AppColors.white,
                              fontStyle: i % 3 == 2
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                            ),
                            child: Text(item.label),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (_) => const MainShell()),
                        );
                      },
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Save',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.background,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (_) => const MainShell()),
                        );
                      },
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.greyDark,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Skip',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ),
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
}
