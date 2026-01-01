import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class StreakShimmer extends StatelessWidget {
  const StreakShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF90F7FC),
      body: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: SizedBox(
                height: 1000,
                child: Stack(
                  children: [
                    ...List.generate(8, (index) {
                      final top = 900 - (index * 100);
                      final left = [160, 260, 100, 100, 230, 100, 60, 180][index % 8];
                      return Positioned(
                        top: top.toDouble(),
                        left: left.toDouble(),
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    }),
                    Positioned(
                      top: 400,
                      left: 170,
                      child: Container(
                        width: 180,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 50,
              left: 16,
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

