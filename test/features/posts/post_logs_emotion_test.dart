import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/core/styles/theme_colors.dart';
import 'package:feeltok/core/utils/date_labels.dart';
import 'package:feeltok/features/calendar/data/emotion_log_store.dart';
import 'package:feeltok/features/posts/data/post_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a post also logs the same emotion for that day', () async {
    final today = DateLabels.dateOnly(DateTime.now());
    final before = EmotionLogStore.instance.logsOn(today).length;

    await PostStore.instance.add(
      theme: HiSixTheme.mindfulness,
      body: 'Five quiet minutes',
    );

    final logs = EmotionLogStore.instance.logsOn(today);
    expect(logs.length, before + 1);
    expect(logs.last.theme, HiSixTheme.mindfulness);
    expect(logs.last.note, 'Five quiet minutes');
    expect(EmotionLogStore.instance.themeOn(today), HiSixTheme.mindfulness);
  });

  test('each theme has its own colour', () {
    final colors = {for (final theme in HiSixTheme.values) theme.color};
    expect(colors.length, HiSixTheme.values.length);
  });

  test('a day with no logs has no theme, so no marker', () {
    expect(EmotionLogStore.instance.themeOn(DateTime(2000, 1, 1)), isNull);
  });

  test('deleting a post keeps the emotion log it created', () async {
    final today = DateLabels.dateOnly(DateTime.now());
    await PostStore.instance.add(theme: HiSixTheme.love, body: 'Kept log');
    final post = PostStore.instance.mine.firstWhere(
      (p) => p.body == 'Kept log',
    );
    await PostStore.instance.delete(post.id);

    expect(
      EmotionLogStore.instance.logsOn(today).any((l) => l.note == 'Kept log'),
      isTrue,
    );
  });
}
