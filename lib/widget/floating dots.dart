import 'dart:math';

import 'package:flutter/material.dart';

class FloatingDots extends StatelessWidget {
  final Animation<double> animation;

  const FloatingDots({
    super.key,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) {
        return Stack(
          children: List.generate(50, (index) {
            final random = Random(index);

            final x = random.nextDouble() * size.width;

            final speed = 250 + random.nextDouble() * 300;

            final y =
                (random.nextDouble() * size.height +
                    animation.value * speed) %
                    size.height;

            final dotSize = 4 + random.nextDouble() * 8;

            return Positioned(
              left: x,
              top: y,
              child: Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(.55),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }
}