import 'package:flutter/material.dart';

class EmotionChips extends StatelessWidget {
  final String selectedEmotion;
  final ValueChanged<String> onSelected;

  const EmotionChips({
    super.key,
    required this.selectedEmotion,
    required this.onSelected,
  });

  static const emotions = ['Okay', 'Neutral', 'Tired'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      spacing: 8,
      children: emotions.map((emotion) {
        final isSelected = emotion == selectedEmotion;

        return ChoiceChip(
          label: Text(emotion),
          selected: isSelected,
          selectedColor:
              theme.colorScheme.primary.withValues(alpha: 0.15),
          backgroundColor:
              theme.colorScheme.surfaceContainerHighest, // ✅ FIXED
          side: BorderSide(
            color: theme.dividerColor.withValues(alpha: 0.45),
          ),
          onSelected: (_) => onSelected(emotion),
        );
      }).toList(),
    );
  }
}
