import 'package:fjelia_core/services/strength/exercise_video.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../theme/fjelia_style.dart';

/// Each exercise's videos, looked up once; tests put in their own reader.
final exerciseVideos = ExerciseVideoFinder((uri) async {
  final r = await http
      .get(uri, headers: youtubeRequestHeaders)
      .timeout(const Duration(seconds: 15));
  return r.statusCode == 200 ? r.body : '';
});

/// The first three YouTube videos for an exercise side by side, each a
/// still and its title; a tap plays it in YouTube. Nothing while they are
/// looked up or when none are found.
class ExerciseVideos extends StatelessWidget {
  const ExerciseVideos(this.name, {super.key});
  final String name;

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: exerciseVideos.find(name),
    builder: (context, snap) {
      final videos = snap.data ?? const <ExerciseVideo>[];
      if (videos.isEmpty) return const SizedBox.shrink();
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, v) in videos.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(child: _Video(v)),
          ],
          // Three columns even with fewer videos.
          for (var i = videos.length; i < 3; i++) ...[
            const SizedBox(width: 8),
            const Expanded(child: SizedBox.shrink()),
          ],
        ],
      );
    },
  );
}

class _Video extends StatelessWidget {
  const _Video(this.video);
  final ExerciseVideo video;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: video.title,
    excludeSemantics: true,
    child: InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () =>
          launchUrl(video.watchUri, mode: LaunchMode.externalApplication),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    '${video.thumbnailUri}',
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        ColoredBox(color: fjMuted.withValues(alpha: .15)),
                  ),
                  const Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Color(0x99000000),
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(5),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            video.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, color: fjInk70),
          ),
        ],
      ),
    ),
  );
}
