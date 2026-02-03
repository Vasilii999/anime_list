import 'package:grafql/utils/presentation_export.dart';


class FlLogo extends StatefulWidget {
  const FlLogo({super.key});

  @override
  State<FlLogo> createState() => _FlLogoState();
}

class _FlLogoState extends State<FlLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      reverseDuration: Duration(seconds: 2),
      vsync: this, // Передаем this как TickerProvider
    );

    // _animation будет изменяться от 0.0 до 1.0
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut,reverseCurve: Curves.easeInOut);

    _controller.repeat(reverse: true); // Запускаем анимацию
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition( // Пример использования готового Transition-виджета
      scale: _animation,
      child: const Padding(
        padding: EdgeInsets.all(8.0),
        child: FlutterLogo(size: 150.0),
      ),
    );
  }
}
