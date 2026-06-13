import 'package:flutter/material.dart';

class RobotHeader extends StatefulWidget {
  const RobotHeader({super.key});

  @override
  State<RobotHeader> createState() => _RobotHeaderState();
}

class _RobotHeaderState extends State<RobotHeader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -5.0, end: 5.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                width: 120,
                height: 120,
                color: Colors.white,
                child: Image.asset(
                  'assets/images/robot_avatar.png', 
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.android_rounded, size: 60, color: Colors.blue);
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}