import 'dart:math' as math;
import 'package:grafql/utils/presentation_export.dart';

class FastSpinningComponent extends StatefulWidget {
  final Widget? child;
  const FastSpinningComponent({super.key, this.child});

  @override
  State<FastSpinningComponent> createState() => _FastSpinningComponentState();
}

class _FastSpinningComponentState extends State<FastSpinningComponent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    _controller = AnimationController(
      //Время анимации
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _animation =
        Tween<double>(
          // Изменение значения анимации от начального до конечного
          begin: 0,
          end: 12 * math.pi, // 6 полных оборотов (2π радиан = 360 градусов
        ).animate(
          CurvedAnimation(
            // Кривая анимации/Способ изменения скорости
            parent: _controller,
            curve: Curves.easeInOut, // Замедление в начале и конце
          ),
        );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _FastSpinningComponent(
      animation: _animation,
      child: widget.child ?? Container(height: 50, width: 50, color: Colors.purple),
    );
  }
}

class _FastSpinningComponent extends AnimatedWidget { // Виджет для анимации
  const _FastSpinningComponent({
    required Animation<double> animation,
    this.child,
  }) : super(listenable: animation);

  final Widget? child;

  Animation<double> get animation => listenable as Animation<double>; // Получаем анимацию из listenable

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(angle: animation.value, child: child);
  }
}
