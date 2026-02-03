import 'package:grafql/utils/presentation_export.dart';
import 'dart:math' as math;


class FlLogoSpinning extends StatefulWidget {
  const FlLogoSpinning({super.key});

  @override
  State<FlLogoSpinning> createState() => _FlLogoSpinningState();
}

class _FlLogoSpinningState extends State<FlLogoSpinning> with SingleTickerProviderStateMixin{
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this, // Используем миксин
    )..repeat(); // Запускаем анимацию на повторение
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        // Эта часть будет перестраиваться
        return Transform.rotate(
          angle: _controller.value * 2.0 * math.pi,
          child: child, // Этот child НЕ будет перестраиваться
        );
      },
      child: FlutterLogo(size: 50), // Этот виджет создается один раз
    );
  }
}
