import 'package:flutter/material.dart';
import '../services/ai_support_service.dart';
import '../services/reflection_service.dart';

class AiSupportScreen extends StatefulWidget {
  final String selectedMood;
  final List<String> selectedEmotions;

  const AiSupportScreen({
    super.key,
    required this.selectedMood,
    required this.selectedEmotions,
  });

  @override
  State<AiSupportScreen> createState() => _AiSupportScreenState();
}

class _AiSupportScreenState extends State<AiSupportScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<_ChatMessage> _messages = [];
  final List<String> _safeUserMessages = [];

  bool _isLoading = false;

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _isLoading = true;
    });

    _controller.clear();

    // =========================
    // 🚨 SAFETY GATE
    // =========================
    if (AiSupportService.instance.isCrisisMessage(text)) {
      final crisisText =
          AiSupportService.instance.crisisResponse();

      setState(() {
        _messages.add(_ChatMessage(text: crisisText, isUser: false));
        _isLoading = false;
      });

      return; // ❌ No AI call, ❌ No memory
    }

    // =========================
    // 🤖 AI RESPONSE
    // =========================
    final aiText = await AiSupportService.instance.generateResponse(
      userMessage: text,
      mood: widget.selectedMood,
      emotions: widget.selectedEmotions,
    );

    if (!mounted) return;

    setState(() {
      _messages.add(_ChatMessage(text: aiText, isUser: false));
      _isLoading = false;
    });

    // =========================
    // 🧠 MEMORY (SAFE ONLY)
    // =========================
    if (AiSupportService.instance.canStoreMemory(text)) {
      _safeUserMessages.add(text);

      final summary =
          await AiSupportService.instance.summarizeForMemory(
        safeUserMessages: _safeUserMessages,
      );

      await ReflectionService.instance.saveAiMemorySummary(
        summary: summary,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calmo Support'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, index) {
                return _ChatBubble(message: _messages[index]);
              },
            ),
          ),

          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: const InputDecoration(
                      hintText: 'Type what’s on your mind…',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==============================
// 🧩 CHAT MODELS
// ==============================
class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage({
    required this.text,
    required this.isUser,
  });
}

class _ChatBubble extends StatelessWidget {
  final _ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      alignment:
          message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(maxWidth: 300),
        decoration: BoxDecoration(
          color: message.isUser
              ? theme.colorScheme.primaryContainer
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          message.text,
          style: theme.textTheme.bodyMedium,
        ),
      ),
    );
  }
}
