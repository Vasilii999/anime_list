import 'dart:math' as math;

import 'package:grafql/utils/presentation_export.dart';

class FastSpinning extends StatefulWidget {
   const FastSpinning({super.key});
 
   @override
   State<FastSpinning> createState() => _FastSpinningState();
 }
 
 class _FastSpinningState extends State<FastSpinning> with SingleTickerProviderStateMixin{
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    _controller = AnimationController( //Время анимации
        vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();


    _animation = Tween<double>( // Изменение значения анимации от начального до конечного
      begin: 0.0,
      end: 12 * math.pi, // 6 полных оборотов (2π радиан = 360 градусов
    ).animate(
      CurvedAnimation( // Кривая анимации/Способ изменения скорости
        parent: _controller,
        curve: Curves.easeInOut, // Замедление в начале и конце
      ),
    );

    // _animation = CurvedAnimation( // Кривая анимации/Способ изменения скорости
    //     parent: _controller,
    //     curve: Curves.easeInOut, // Замедление в начале и конце
    // );

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

   @override
   Widget build(BuildContext context) {
     return AnimatedBuilder( // Виджет для построения анимации
       animation: _animation,
       builder: (context, child) {
         return Transform.rotate( // Вращение
           angle: _animation.value, // Текущее значение анимации
           child: child,
         );
       },
         child: Container(height: 50,width: 50,color: Colors.green,),
     );
   }
 }
 