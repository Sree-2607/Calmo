import 'package:flutter/material.dart';
import '../widgets/mood_selector.dart';
import '../widgets/emotion_chips.dart';
import 'reflection_history_screen.dart';
import 'ai_support_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedMood = '';
  String _selectedEmotion = '';

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calmo'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFEED049),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AiSupportScreen(
                selectedMood: _selectedMood,
                selectedEmotions:
                    _selectedEmotion.isEmpty ? [] : [_selectedEmotion],
              ),
            ),
          );
        },
        child: const Icon(Icons.support_agent),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🌤 Presence Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_greeting(),
                      style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(
                    'How are you feeling right now?',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            MoodSelector(
              selectedMood: _selectedMood,
              onMoodSelected: (mood) =>
                  setState(() => _selectedMood = mood),
            ),
            const SizedBox(height: 20),

            EmotionChips(
              selectedEmotion: _selectedEmotion,
              onSelected: (emotion) =>
                  setState(() => _selectedEmotion = emotion),
            ),
            const SizedBox(height: 32),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const ReflectionHistoryScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: theme.colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.history),
                    SizedBox(width: 12),
                    Text('View past reflections'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
