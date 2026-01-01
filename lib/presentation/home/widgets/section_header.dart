import 'package:flutter/material.dart';
import '../../common/common.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({
    super.key,
    required this.title,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    if (onSeeAll != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: AppTextStyles.h4.copyWith(fontWeight: FontWeight.w600)),
          GestureDetector(
            onTap: onSeeAll,
            child: Text('View all', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      );
    }
    return Text(title,
        style: AppTextStyles.h4.copyWith(fontWeight: FontWeight.w600));
  }
}
