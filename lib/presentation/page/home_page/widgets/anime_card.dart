import 'package:flutter/material.dart';
import 'package:grafql/gen/anime_list.graphql.dart';

class AnimeCard extends StatelessWidget {
  final Query$AnimeList$Page$media? anime;

  const AnimeCard({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              anime?.bannerImage ??
                  'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: Center(child: Text('No Image')),
                );
              },
            ),
          ),
          Text(
            anime?.title?.native ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.black),
          ),
          Text(
            anime?.title?.romaji ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.black),
          )
        ],
      ),
    );
  }
}
