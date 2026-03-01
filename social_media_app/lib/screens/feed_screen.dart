import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<Map<String, String>> stories = [
    {"name": "Your Story", "img": "https://images.unsplash.com/photo-1722573783570-9811ce67025e?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"},
    {"name": "Girl", "img": "https://images.unsplash.com/photo-1632506823413-200b3d091e90?q=80&w=700&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"},
    {"name": "Anime Girl", "img": "https://images.unsplash.com/photo-1708034677699-6f39d9c59f6e?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"},
    {"name": "Sport Car", "img": "https://images.unsplash.com/photo-1542362567-b07e54358753?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"},
  ];

  final List<Map<String, String>> mockPosts = [
    {
      "username": "travel_explorer",
      "avatar": "https://picsum.photos/id/64/200",
      "type": "image",
      "content": "Exploring the dark mountains today! 🌙",
      "url": "https://picsum.photos/id/10/600/400"
    },
    {
      "username": "nature_lover",
      "avatar": "https://picsum.photos/id/65/200",
      "type": "video",
      "content": "Check out this amazing nature video! 🌿",
      "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"
    },
    {
      "username": "coding_vibes",
      "avatar": "https://picsum.photos/id/66/200",
      "type": "video",
      "content": "My new workspace setup! 💻",
      "url": "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4"
    },
    {
      "username": "Race Car Fan",
      "avatar": "https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTl8fGNhcnN8ZW58MHx8MHx8fDA%3D",
      "type": "image",
      "content": "See how the beauty car it is!",
      "url": "https://images.unsplash.com/photo-1602777924012-f8664ffeed27?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjN8fGNhcnN8ZW58MHx8MHx8fDA%3D"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 115,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: stories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [Colors.purple, Colors.orange, Colors.yellow],
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Color(0xFF121212),
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(stories[index]['img']!),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(stories[index]['name']!, style: const TextStyle(fontSize: 11, color: Colors.white70)),
                  ],
                ),
              );
            },
          ),
        ),
        const Divider(color: Colors.white12, height: 1),
        Expanded(
          child: ListView.builder(
            itemCount: mockPosts.length,
            itemBuilder: (context, index) {
              return PostCard(post: mockPosts[index]);
            },
          ),
        ),
      ],
    );
  }
}
