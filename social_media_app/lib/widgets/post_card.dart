import 'package:flutter/material.dart';
import 'video_post.dart';
import '../screens/inbox_screen.dart';

class PostCard extends StatefulWidget {
  final Map<String, String> post;
  final int postIndex;
  
  const PostCard({
    super.key, 
    required this.post,
    this.postIndex = 0,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  int likeCount = 0;

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
      if (isLiked) {
        likeCount++;
        // Add notification
        NotificationService.addLikeNotification(
          widget.post['username']!,
          'like',
          widget.post['type']!,
        );
      } else {
        likeCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.white12,
            backgroundImage: NetworkImage(widget.post['avatar']!),
          ),
          title: Text(
            widget.post['username']!,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          trailing: PopupMenuButton<String>(
            icon: const Icon(Icons.more_horiz, color: Colors.white70),
            color: const Color(0xFF2C2C2C),
            onSelected: (String value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Selected: $value"), duration: const Duration(seconds: 1)),
              );
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'Fullscreen',
                child: ListTile(
                  leading: Icon(Icons.fullscreen, color: Colors.white),
                  title: Text('View Fullscreen', style: TextStyle(color: Colors.white)),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'Interested',
                child: ListTile(
                  leading: Icon(Icons.thumb_up_alt_outlined, color: Colors.white),
                  title: Text('Interested', style: TextStyle(color: Colors.white)),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'Not Interested',
                child: ListTile(
                  leading: Icon(Icons.thumb_down_alt_outlined, color: Colors.white),
                  title: Text('Not Interested', style: TextStyle(color: Colors.white)),
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'Report',
                child: ListTile(
                  leading: Icon(Icons.report_problem_outlined, color: Colors.redAccent),
                  title: Text('Report', style: TextStyle(color: Colors.redAccent)),
                ),
              ),
            ],
          ),
        ),
        widget.post['type'] == 'video'
            ? VideoPost(videoUrl: widget.post['url']!)
            : Container(
          height: 450,
          width: double.infinity,
          color: Colors.black,
          child: Image.network(
            widget.post['url']!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 450,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Row(
            children: [
              IconButton(
                onPressed: _toggleLike,
                icon: Icon(
                  isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.red : Colors.white,
                  size: 28,
                ),
              ),
              IconButton(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 26)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.repeat, color: Colors.white, size: 26)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined, color: Colors.white, size: 26)),
              const Spacer(),
              if (likeCount > 0)
                Text(
                  '$likeCount likes',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: Text(
            widget.post['content']!,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
        const SizedBox(height: 10),
        const Divider(color: Colors.white12, height: 1),
      ],
    );
  }
}
