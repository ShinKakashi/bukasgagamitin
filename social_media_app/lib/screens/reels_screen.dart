import 'package:flutter/material.dart';
import '../widgets/video_post.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  final List<Map<String, String>> mockReels = [
    {
      "username": "travel_explorer",
      "avatar": "https://picsum.photos/id/64/200",
      "description": "Amazing sunset views! 🌅 #travel #nature",
      "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "username": "dance_queen",
      "avatar": "https://picsum.photos/id/65/200",
      "description": "Dance challenge! 💃🕺 #dance #viral",
      "url": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4"
    },
    {
      "username": "foodie_life",
      "avatar": "https://picsum.photos/id/66/200",
      "description": "Making pasta from scratch! 🍝 #food #cooking",
      "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "username": "fitness_guru",
      "avatar": "https://picsum.photos/id/67/200",
      "description": "Morning workout routine 💪 #fitness #gym",
      "url": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: mockReels.length,
      itemBuilder: (context, index) {
        final reel = mockReels[index];
        return Stack(
          fit: StackFit.expand,
          children: [
            // Video Player
            VideoPost(videoUrl: reel['url']!),
            
            // BOTTOM RIGHT: Avatar + Icons in COLUMN (vertical) - Avatar + Heart + Comment + Save + Share
            Positioned(
              bottom: 80,
              right: 16,
              child: Column(
                children: [
                  // Avatar with red + circle (centered on avatar)
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(reel['avatar']!),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildActionButton(Icons.favorite, '1.2M'),
                  const SizedBox(height: 16),
                  _buildActionButton(Icons.message, '234'),
                  const SizedBox(height: 16),
                  _buildActionButton(Icons.bookmark, '12.5K'),
                  const SizedBox(height: 16),
                  _buildShareButton(Icons.reply, '8.2K'),
                ],
              ),
            ),

            // BOTTOM: Description with username
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username in description area
                    Text(
                      '@${reel['username']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reel['description']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Music indicator
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.music_note, color: Colors.white, size: 16),
                          SizedBox(width: 4),
                          Text(
                            'Original Sound',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildIconButton(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildTopActionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildShareButton(IconData icon, String label) {
    return Column(
      children: [
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..scale(-1.0, 1.0),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
