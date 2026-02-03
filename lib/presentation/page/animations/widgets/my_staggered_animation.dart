import 'dart:math' as math;
import 'package:grafql/utils/presentation_export.dart';

class MyStaggeredAnimation extends StatefulWidget {
  final Widget? child;

  const MyStaggeredAnimation({super.key, this.child});

  @override
  State<MyStaggeredAnimation> createState() => _MyStaggeredAnimationState();
}

class _MyStaggeredAnimationState extends State<MyStaggeredAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotation;
  late Animation<double> _width;
  late Animation<double> _height;
  late Animation<Color?> _color;

  @override
  void initState() {
    //Время анимации
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    //обороты
    _rotation = Tween<double>(
      begin: 0.0,
      end: 16 * math.pi,// 8 полных оборотов (2π радиан = 360 градусов)
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.1, 0.9,curve: Curves.easeInOut)));// начать после 10% и закончить до 90%

    //ширина
    _width = Tween<double>(
      begin: 50,
      end: 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.1, 0.9,curve: Curves.linear))); //curve: Interval(0.0, 0.5,curve: Curves.linear) для разделения анимации

    //высота
    _height = Tween<double>(
      begin: 50,
      end: 15,
    ).animate(CurvedAnimation(parent: _controller, curve: Interval(0.1, 0.9,curve: Curves.linear)));

    _color = ColorTween(
      begin: Colors.red,
      end: Colors.blue,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _MyStaggeredAnimation(
      controller: _controller,
      rotation: _rotation,
      width: _width,
      height: _height,
      color: _color,
      child: widget.child,
    );
  }
}

class _MyStaggeredAnimation extends AnimatedWidget {
  final AnimationController controller;
  final Animation<double> rotation;
  final Animation<double> width;
  final Animation<double> height;
  final Animation<Color?> color;
  final Widget? child;

  const _MyStaggeredAnimation({
    required this.controller,
    required this.rotation,
    required this.width,
    required this.height,
    required this.color,
    this.child,
  }) : super(
         listenable: controller,
       );

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotation.value,
      child: SizedBox(
        width: width.value,
        height: height.value,
        child: Container(
          decoration: BoxDecoration(color: color.value),
          child: child,
        ),
      ),
    );
  }
}
