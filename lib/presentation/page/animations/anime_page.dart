import 'widgets/widgets.dart';
import 'package:grafql/utils/presentation_export.dart';

class AnimePage extends StatefulWidget {
  final  Query$AnimeList$Page$media anime;
  const AnimePage({super.key, required this.anime});

  @override
  State<AnimePage> createState() => _AnimePageState();
}

class _AnimePageState extends State<AnimePage>
    with TickerProviderStateMixin {
  // Добавляем миксин для TickerProvider

  bool isTap = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('${widget.anime.title!.romaji}')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: widget.anime.id,
                child: AnimeCard(anime: widget.anime),
              ),
              Text('Genres: ${widget.anime.genres!.join(', ')}',style: TextStyle(fontSize: 18),),
              // SizedBox(height: 32),
              // FlLogo(),
              // SizedBox(height: 32),
              // FlLogoSpinning(),
              // SizedBox(height: 40),
              // FastSpinning(),
              // SizedBox(height: 40),
              // Row(
              //   mainAxisAlignment: .spaceAround,
              //   children: [
              //     RepaintBoundary(child: FastSpinningComponent()),
              //     RepaintBoundary(child: MyStaggeredAnimation()),
              // ],),
              // SizedBox(height: 40),
              // Row(
              //   mainAxisAlignment: .spaceAround,
              //   children: [
              //     GestureDetector(
              //       onTap: () {
              //         isTap = !isTap;
              //         setState(() {});
              //       },
              //       child: AnimatedContainer(
              //         duration: const Duration(seconds: 3),
              //         width: isTap ? 100 : 50,
              //         height: isTap ? 100 : 50,
              //         color: Colors.orange,
              //         curve: Curves.bounceInOut,
              //       ),
              //     ),
              //     SizedBox(width: 20),
              //     GestureDetector(
              //       onTap: () {
              //         isTap = !isTap;
              //         setState(() {});
              //       },
              //       child: AnimatedOpacity(
              //         opacity: isTap ? 0.0 : 1.0,
              //         duration: const Duration(seconds: 3),
              //         curve: Curves.linear,
              //         child: Container(
              //           width: 50,
              //           height: 50,
              //           color: Colors.amber,
              //         ),
              //       ),
              //     ),
              //     SizedBox(width: 20),
              //     GestureDetector(
              //       onTap: () {
              //         isTap = !isTap;
              //         setState(() {});
              //       },
              //       child: AnimatedContainer(
              //         duration: const Duration(seconds: 3),
              //         curve: Curves.linear,
              //         width: isTap ? 100 : 50,
              //         height: isTap ? 100 : 50,
              //         color: isTap ? Colors.teal : Colors.amber,
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
