import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/theme.dart';

class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..forward();

  late final List<_Particle> _particles = List.generate(42, (index) {
    final random = Random(index * 17 + 3);
    return _Particle(
      x: random.nextDouble(),
      delay: random.nextDouble() * 0.25,
      speed: 0.55 + random.nextDouble() * 0.7,
      size: 5 + random.nextDouble() * 6,
      color: [
        TriviaColors.cyan,
        TriviaColors.violet,
        TriviaColors.magenta,
        TriviaColors.success,
      ][index % 4],
    );
  });

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _ConfettiPainter(
              progress: _controller.value,
              particles: _particles,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _Particle {
  const _Particle({
    required this.x,
    required this.delay,
    required this.speed,
    required this.size,
    required this.color,
  });

  final double x;
  final double delay;
  final double speed;
  final double size;
  final Color color;
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter({required this.progress, required this.particles});

  final double progress;
  final List<_Particle> particles;

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final t = ((progress - particle.delay) / particle.speed).clamp(0.0, 1.0);
      if (t <= 0) {
        continue;
      }
      final paint = Paint()..color = particle.color.withValues(alpha: 1 - t);
      final dx = particle.x * size.width + sin(t * 10 + particle.x * 8) * 18;
      final dy = t * size.height;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(dx, dy),
            width: particle.size,
            height: particle.size * 0.55,
          ),
          const Radius.circular(2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
