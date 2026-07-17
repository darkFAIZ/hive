import 'package:flutter/material.dart';

class AiPage extends StatelessWidget {
  const AiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 212, 144),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 251, 238, 219),
        title: Text(
          'BitBee',
          style: TextStyle(
            color: Color.fromARGB(255, 132, 108, 60),
          ), // rgba(132, 108, 60)
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildAiMessage(
                    "Hello I'm BitBee! What can I help you today?",
                  ),
                  _buildUserMessage(
                    "Im looking for place to live in Jakarta Barat? im from kalimantan btw.",
                  ),
                  _buildAiRecommendation(
                    "Sounds Great Here is the place you can stay in Jakarta Barat.",
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                IconButton(
                  color: Color.fromARGB(255, 243, 162, 47),
                  icon: Image.asset(
                  'assets/images/send.png',
                  width: 47,
                  height: 47,
                ),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiMessage(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text),
      ),
    );
  }

  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.orangeAccent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildAiRecommendation(String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text),
          const SizedBox(height: 10),
          ...['Anggrek Residence', 'Lippo Mall Puri', 'Vittoria Residence'].map(
            (place) => ListTile(
              leading: Container(
                width: 40,
                height: 40,
                color: Colors.grey[300],
                child: const Icon(Icons.home),
              ),
              title: Text(place, style: const TextStyle(fontSize: 12)),
              subtitle: Text(
                'https://maps.app.goo.gl/...',
                style: const TextStyle(fontSize: 10, color: Colors.blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
