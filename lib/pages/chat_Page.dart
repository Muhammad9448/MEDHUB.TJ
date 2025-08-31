import 'package:flutter/material.dart';

void main() {
  runApp(const ChatPage());
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          title: const Text(
            "Cӯҳбат",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search, color: Colors.black),
            )
          ],
        ),
        body: Column(
          children: [
            // Tabs (ҳама / гурӯҳҳо / зангҳо)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text(
                          "Ҳамма",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text("гурӯҳҳо"),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text("зангҳо"),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Chat list
            Expanded(
              child: ListView(
                children: const [
                  ChatTile(
                    image: "https://randomuser.me/api/portraits/men/32.jpg",
                    name: "Dr. Marcus Horizon",
                    message: "I don’t have any fever, but headache...",
                    time: "10:24",
                    unread: true,
                  ),
                  ChatTile(
                    image: "https://randomuser.me/api/portraits/women/45.jpg",
                    name: "Dr. Alysa Hana",
                    message: "Hello, How can I help you?",
                    time: "09:04",
                    doubleTick: true,
                  ),
                  ChatTile(
                    image: "https://randomuser.me/api/portraits/women/12.jpg",
                    name: "Dr. Maria Elena",
                    message: "Do you have fever?",
                    time: "08:57",
                    doubleTick: true,
                  ),
                ],
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          onPressed: () {},
          child: const Icon(Icons.chat, color: Colors.white),
        ),
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String image;
  final String name;
  final String message;
  final String time;
  final bool unread;
  final bool doubleTick;

  const ChatTile({
    super.key,
    required this.image,
    required this.name,
    required this.message,
    required this.time,
    this.unread = false,
    this.doubleTick = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: NetworkImage(image),
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(time, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 5),
          if (unread)
            const Icon(Icons.circle, size: 10, color: Colors.blue)
          else if (doubleTick)
            const Icon(Icons.done_all, size: 18, color: Colors.grey),
        ],
      ),
    );
  }
}
