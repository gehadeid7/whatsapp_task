import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class AppColors {
  static const green = Color(0xFF168C4B);
  static const black = Color(0xFF181818);
  static const gray = Color(0xFF232D36);
  static const white = Colors.white;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.green,
        foregroundColor: AppColors.white,
        titleSpacing: 0,
        leading: const Icon(Icons.arrow_back_ios_new, size: 18),
        title: const Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
            SizedBox(width: 10),
            Text(
              'John Safwat',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.call_outlined),
          SizedBox(width: 16),
          Icon(Icons.videocam_outlined),
          SizedBox(width: 16),
          Icon(Icons.more_vert),
          SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: AppColors.black,
          image: DecorationImage(
            image: AssetImage('assets/images/chat_bg.png'),
            repeat: ImageRepeat.repeat,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                children: const [
                  MessageBubble('Hello !', true),
                  MessageBubble('Hello !', false),
                  MessageBubble(
                    'Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!',
                    true,
                  ),
                  MessageBubble(
                    null,
                    true,
                    image: 'assets/images/route_logo.png',
                  ),
                  MessageBubble('Great Content To learn Flutter', false),
                ],
              ),
            ),
            const InputBar(),
          ],
        ),
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String? text;
  final bool isIncoming;
  final String? image;

  const MessageBubble(
    this.text,
    this.isIncoming, {
    super.key,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(16);

    return Align(
      alignment: isIncoming ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isIncoming ? AppColors.green : AppColors.gray,
          borderRadius: BorderRadius.only(
            topLeft: isIncoming ? Radius.zero : radius,
            topRight: isIncoming ? radius : Radius.zero,
            bottomLeft: radius,
            bottomRight: radius,
          ),
        ),
        child: image != null
            ? Image.asset(image!)
            : Text(
                text!,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }
}

class InputBar extends StatelessWidget {
  const InputBar({super.key});

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(30)),
      borderSide: BorderSide(color: AppColors.green),
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 12),
        child: Row(
          children: [
            const Expanded(
              child: TextField(
                style: TextStyle(color: AppColors.white),
                decoration: InputDecoration(
                  hintText: 'Type a Message ...',
                  hintStyle: TextStyle(color: AppColors.white, fontSize: 12),
                  prefixIcon: Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.white,
                  ),
                  suffixIcon: Icon(
                    Icons.send_outlined,
                    color: AppColors.white,
                  ),
                  enabledBorder: border,
                  focusedBorder: border,
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.green,
                foregroundColor: AppColors.white,
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
              ),
              child: const Icon(Icons.mic_none_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
