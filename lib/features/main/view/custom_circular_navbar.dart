import 'package:flutter/material.dart';

class CustomCircularNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomCircularNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  static const Color activeColor = Color(0xFF112E76);
  static const Color inactiveColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    final double navHeight = 80;
    final double circleSize = 60;

    return SizedBox(
      height: navHeight,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          /// NAV BAR CONTAINER
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: navHeight,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildItem(Icons.insights_outlined, "Predict", 0),
                  _buildItem(Icons.history, "History", 1),

                  SizedBox(width: circleSize), // space for center button

                  _buildItem(Icons.air, "Exercise", 3),
                  _buildItem(Icons.menu_book_outlined, "Risks", 4),
                ],
              ),
            ),
          ),

          /// FLOATING CENTER BUTTON
          Positioned(
             top: -18,
            child: GestureDetector(
              onTap: () => onTap(2),
              child: Container(
                height: circleSize,
                width: circleSize,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: activeColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.home,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ---------------- NAV ITEM ----------------
  Widget _buildItem(IconData icon, String label, int index) {
    final bool isActive = currentIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap(index),
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Active indicator line
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: isActive ? 3 : 2,
              width: isActive ? 40 : 0,
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                color: isActive ? activeColor : Colors.transparent,
                borderRadius: BorderRadius.circular(3),
              ),
            ),

            Icon(
              icon,
              size: 24, // Adjust icon size here
              color: isActive ? activeColor : inactiveColor.withOpacity(0.6),
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                fontSize: 12, // Adjust font size here
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
