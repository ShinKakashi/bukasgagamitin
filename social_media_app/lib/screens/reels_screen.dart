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
            
            // Overlay Content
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
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // User info and description
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundImage: NetworkImage(reel['avatar']!),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '@${reel['username']}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'Follow',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            reel['description']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Action buttons
                    Column(
                      children: [
                        _buildActionButton(Icons.favorite, '1.2M'),
                        const SizedBox(height: 16),
                        _buildActionButton(Icons.comment, '234'),
                        const SizedBox(height: 16),
                        _buildActionButton(Icons.send, 'Share'),
                        const SizedBox(height: 16),
                        _buildActionButton(Icons.bookmark_border, 'Save'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Music indicator
            Positioned(
              bottom: 100,
              left: 16,
              child: Container(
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
            ),
          ],
        );
      },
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
}
