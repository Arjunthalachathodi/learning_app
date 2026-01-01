import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/common.dart';
import '../../application/controllers/streak_controller.dart';
import '../../domain/models/streak_response_model.dart';
import 'widgets/streak_painter.dart';
import 'widgets/streak_shimmer.dart';

class StreakJourneyScreen extends StatefulWidget {
  const StreakJourneyScreen({super.key});

  @override
  State<StreakJourneyScreen> createState() => _StreakJourneyScreenState();
}

class _StreakJourneyScreenState extends State<StreakJourneyScreen> {
  final ScrollController _scrollController = ScrollController();
  final double _daySpacing = 100.0;
  final double _bottomPadding = 80.0;
  late double _totalHeight;
  int? _selectedDay; // Track which day is clicked

  @override
  void initState() {
    super.initState();
    // Initialize controller
    Get.put(StreakController());
    
    // Scroll to current day after data loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDay();
    });
  }

  void _scrollToCurrentDay() {
    final controller = Get.find<StreakController>();
    if (controller.streakData.value != null && _scrollController.hasClients) {
      final currentDay = controller.currentDay;
      final totalDays = controller.totalDays;
      if (currentDay > 0 && totalDays > 0) {
        final scrollPosition = (totalDays - currentDay) * _daySpacing;
        _scrollController.animateTo(
          scrollPosition,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final StreakController controller = Get.find<StreakController>();

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const StreakShimmer();
        }

        if (controller.errorMessage.value.isNotEmpty &&
            controller.streakData.value == null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${controller.errorMessage.value}',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.fetchStreakData(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final totalDays = controller.totalDays;
        final days = controller.days;
        final currentDay = controller.currentDay;
        final currentDayData = controller.currentDayData;

        if (totalDays == 0 || days.isEmpty) {
          return const Center(
            child: Text('No streak data available'),
          );
        }

        _totalHeight = (totalDays * _daySpacing) + _bottomPadding + 100;

        // Scroll to current day when data loads (using currentDay from API)
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Future.delayed(const Duration(milliseconds: 100), () {
            _scrollToCurrentDay();
          });
        });

        final List<double> xOffsets = [160, 260, 100, 100, 230, 100, 60, 180];

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFFE3F2FD), // Light blue at top
                const Color(0xFFB3E5FC), // Slightly deeper teal-blue at bottom
              ],
            ),
          ),
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    // Close popup when tapping outside (but not on day bubbles)
                    if (_selectedDay != null) {
                      setState(() {
                        _selectedDay = null;
                      });
                    }
                  },
                  child: SizedBox(
                    height: _totalHeight,
                    child: Stack(
                      children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: StreakPathPainter(
                            totalDays: totalDays,
                            spacing: _daySpacing,
                          ),
                        ),
                      ),

                      // Sparkle icons scattered across background
                      ...List.generate(8, (index) {
                        return _sparkle(
                          top: _totalHeight - (index * 300) - 100,
                          left: index.isEven ? 280 : (index % 3 == 0 ? 50 : 320),
                          size: index.isEven ? 32 : 24,
                        );
                      }),

                    ...days.map((dayModel) {
                      final day = dayModel.dayNumber;
                      final top = _totalHeight - (day * _daySpacing) - _bottomPadding;
                      final left = (xOffsets[(day - 1) % xOffsets.length]).toDouble();

                      return _dayBubble(
                        day: day,
                        top: top,
                        left: left,
                        isCompleted: dayModel.isCompleted,
                        isCurrent: dayModel.isCurrent,
                        onTap: () {
                          setState(() {
                            // Toggle: if same day clicked, close; otherwise show that day
                            _selectedDay = _selectedDay == day ? null : day;
                          });
                        },
                      );
                    }),

                    // Show popup for selected day or current day
                    Builder(
                      builder: (context) {
                        DayModel? dayToShow;
                        int? dayNumber;
                        
                        if (_selectedDay != null) {
                          dayToShow = controller.getDayByNumber(_selectedDay!);
                          dayNumber = _selectedDay;
                        } else if (currentDayData != null) {
                          dayToShow = currentDayData;
                          dayNumber = currentDay;
                        }

                        if (dayToShow != null && dayNumber != null) {
                          final day = dayNumber;
                          final top = _totalHeight - (day * _daySpacing) - _bottomPadding;
                          final left = (xOffsets[(day - 1) % xOffsets.length]).toDouble();
                          
                          // Position popup above the day bubble, centered horizontally
                          // Adjust left position to center the 180px wide popup relative to the 80px bubble
                          final popupLeft = left + 40 - 90; // Center of bubble (left + 40) minus half popup width (90)
                          
                          return Positioned(
                            top: top - 130,
                            left: popupLeft.clamp(10.0, MediaQuery.of(context).size.width - 190),
                            child: _todayTopicCard(dayToShow.topic, day: day),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                    ],
                  ),
                ),
              ),
            ),
              Positioned(
                top: 50,
                left: 16,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ================= WIDGETS =================

  Widget _sparkle({required double top, required double left, required double size}) {
    return Positioned(
      top: top,
      left: left,
      child: CustomPaint(
        size: Size(size, size),
        painter: _SparklePainter(size: size),
      ),
    );
  }

  Widget _dayBubble({
    required int day,
    required double top,
    required double left,
    required bool isCompleted,
    required bool isCurrent,
    required VoidCallback onTap,
  }) {
    // All days use the same teal color as shown in the design
    return Positioned(
      top: top,
      left: left,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF00ACC1), // Teal color for all days
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.3),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00838F).withValues(alpha: 0.3),
                offset: const Offset(0, 4),
                blurRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Day',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '$day',
                  style: AppTextStyles.h4.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _todayTopicCard(TopicModel topic, {int? day}) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        GestureDetector(
          onTap: () {
            // Close popup when tapped
            setState(() {
              _selectedDay = null;
            });
          },
          child: Container(
            width: 180,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF00ACC1), // Teal
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  topic.title,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                if (topic.modules.isNotEmpty)
                  ...topic.modules.map((module) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            module.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          if (module.description.isNotEmpty &&
                              module.description != module.name)
                            Text(
                              module.description,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          if (module != topic.modules.last)
                            const Divider(color: Colors.white30, height: 16),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
        ),
        // Triangle Pointer pointing down to the day bubble
        Positioned(
          bottom: -8,
          child: Transform.rotate(
            angle: 3.14 / 4,
            child: Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                color: Color(0xFF00ACC1),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Custom painter for four-pointed sparkle icon
class _SparklePainter extends CustomPainter {
  final double size;
  
  _SparklePainter({required this.size});

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final paint = Paint()
      ..color = const Color(0xFF90A4AE).withValues(alpha: 0.6) // Darker blue/gray color
      ..style = PaintingStyle.fill;

    final center = Offset(canvasSize.width / 2, canvasSize.height / 2);
    final radius = size / 2;

    // Draw four-pointed star (diamond shape rotated 45 degrees)
    final path = Path();
    
    // Create a diamond/rhombus shape
    path.moveTo(center.dx, center.dy - radius); // Top
    path.lineTo(center.dx + radius, center.dy); // Right
    path.lineTo(center.dx, center.dy + radius); // Bottom
    path.lineTo(center.dx - radius, center.dy); // Left
    path.close();

    canvas.drawPath(path, paint);
    
    // Draw inner diamond for more detail
    final innerPaint = Paint()
      ..color = const Color(0xFF90A4AE).withValues(alpha: 0.4)
      ..style = PaintingStyle.fill;
    
    final innerPath = Path();
    final innerRadius = radius * 0.6;
    innerPath.moveTo(center.dx, center.dy - innerRadius);
    innerPath.lineTo(center.dx + innerRadius, center.dy);
    innerPath.lineTo(center.dx, center.dy + innerRadius);
    innerPath.lineTo(center.dx - innerRadius, center.dy);
    innerPath.close();
    
    canvas.drawPath(innerPath, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
