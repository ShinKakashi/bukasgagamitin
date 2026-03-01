import 'package:flutter/material.dart';

// Static list to store notifications
class NotificationService {
  static List<Map<String, String>> notifications = [];

  static void addLikeNotification(String username, String type, String mediaType) {
    notifications.insert(0, {
      'username': username,
      'type': type,
      'mediaType': mediaType,
      'time': 'Just now',
    });
  }

  static List<Map<String, String>> getNotifications() {
    return notifications;
  }

  static void clear() {
    notifications.clear();
  }
}

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  @override
  void initState() {
    super.initState();
    // Refresh every time this screen is shown
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final notifications = NotificationService.getNotifications();

    if (notifications.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.mail_outline,
              size: 80,
              color: Colors.white30,
            ),
            SizedBox(height: 16),
            Text(
              'No new notifications',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Your inbox is empty',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blueAccent,
            child: Icon(
              notification['type'] == 'like' ? Icons.favorite : Icons.comment,
              color: Colors.white,
              size: 20,
            ),
          ),
          title: Text(
            notification['type'] == 'like'
                ? 'You heart the ${notification['mediaType']}'
                : 'You commented on a ${notification['mediaType']}',
            style: const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            notification['time']!,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          trailing: const Icon(Icons.chevron_right, color: Colors.white38),
        );
      },
    );
  }
}
