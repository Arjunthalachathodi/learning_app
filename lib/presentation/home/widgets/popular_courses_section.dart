import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'course_card.dart';
import 'section_header.dart';
import '../../../application/controllers/home_controller.dart';

class PopularCoursesSection extends StatefulWidget {
  const PopularCoursesSection({super.key});

  @override
  State<PopularCoursesSection> createState() => _PopularCoursesSectionState();
}

class _PopularCoursesSectionState extends State<PopularCoursesSection> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      final popularCourses = controller.popularCourses;

      if (popularCourses.isEmpty) {
        return const SizedBox.shrink();
      }

      // Set initial selected category if not set
      if (_selectedCategory == null && popularCourses.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          setState(() {
            _selectedCategory = popularCourses.first.name;
          });
        });
      }

      final categories = popularCourses.map((cat) => cat.name).toList();
      final selectedCategory = _selectedCategory ?? categories.first;
      final courses = controller.getCoursesForCategory(selectedCategory);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Popular Courses',
            onSeeAll: () {},
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: categories.map((category) {
              final isSelected = selectedCategory == category;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
                child: _CategoryChip(
                  label: category,
                  isSelected: isSelected,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          courses.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text('No courses available for this category'),
                )
              : GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 0.9,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: courses.map((course) {
                    return CourseCard(course: course);
                  }).toList(),
                )
        ],
      );
    });
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _CategoryChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF00ADB5) : const Color(0xFFE0F7FA),
        borderRadius: BorderRadius.circular(30),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: const Color(0xFF00ADB5).withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF00ADB5),
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }
}
