import 'package:flutter/material.dart';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  void _sendMessage() {
    final userMessage = _controller.text.trim();
    if (userMessage.isEmpty) return;

    setState(() {
      _messages.add({'sender': 'user', 'text': userMessage});
      _messages.add({
        'sender': 'bot',
        'text': _getBotReply(userMessage),
      });
    });

    _controller.clear();
  }

  String _getBotReply(String input) {
    input = input.toLowerCase();
    if (input.contains("hello")) return "Hi there! 👋 How can I help you?";
    if (input.contains("india")) return "India is a beautiful country 🇮🇳!";
    if (input.contains("china")) return "China is known for its rich culture 🇨🇳.";
    if (input.contains("japan")) return "Japan is famous for technology 🇯🇵!";
    if (input.contains("portugal")) return "Portugal is known for its beaches 🇵🇹!";
    if (input.contains("bye")) return "Goodbye! 👋 See you soon.";
    return "I'm just a simple bot. Try saying 'hello' or ask about a country!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ChatBot"),
        backgroundColor: Color(0xFF1A233A),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isUser = msg['sender'] == 'user';
                return Align(
                  alignment:
                  isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                    margin:
                    const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.blue[200] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg['text']!,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Type your message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20))
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send, color: Colors.blueAccent),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
