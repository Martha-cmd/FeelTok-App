import 'package:feeltok/core/constants/hi_six_theme.dart';
import 'package:feeltok/core/utils/date_labels.dart';
import 'package:feeltok/features/calendar/data/emotion_log.dart';
import 'package:feeltok/features/groups/data/group.dart';
import 'package:feeltok/features/groups/data/person.dart';
import 'package:feeltok/features/posts/data/post.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const created = '2026-12-08T09:30:00+00:00';

  test('a feed row becomes a post, mine when I wrote it', () {
    final post = Post.fromRow({
      'id': '1',
      'author_id': 'me',
      'author_name': 'Amara',
      'theme': 'thankYou',
      'body': 'Thank you',
      'created_at': created,
    }, myId: 'me');

    expect(post.theme, HiSixTheme.thankYou);
    expect(post.isMine, isTrue);
    expect(post.isCurated, isFalse);
  });

  test('a curated story row has a title and no author', () {
    final story = Post.fromRow({
      'id': '2',
      'author_id': null,
      'author_name': 'FeelTok',
      'theme': 'mindfulness',
      'title': 'Three slow breaths',
      'body': 'Breathe in for four counts.',
      'created_at': created,
      'like_count': 0,
      'liked_by_me': false,
    }, myId: 'me');

    expect(story.isCurated, isTrue);
    expect(story.title, 'Three slow breaths');
    expect(story.isMine, isFalse);
  });

  test('a feed row carries its like count and whether I liked it', () {
    final post = Post.fromRow({
      'id': '1',
      'author_id': 'someone',
      'author_name': 'Ken',
      'theme': 'love',
      'body': 'Hello',
      'created_at': created,
      'like_count': 3,
      'liked_by_me': true,
    }, myId: 'me');

    expect(post.likeCount, 3);
    expect(post.likedByMe, isTrue);
    expect(post.isMine, isFalse);
  });

  test('an emotion log row keeps its calendar day', () {
    final log = EmotionLog.fromRow({
      'id': '1',
      'log_date': '2026-12-08',
      'theme': 'love',
      'note': '',
      'created_at': created,
    });

    expect(log.date, DateTime(2026, 12, 8));
    expect(DateLabels.isoDate(log.date), '2026-12-08');
  });

  test('a message takes its sender name from the group', () {
    const group = Group(
      id: 'g',
      name: 'Family',
      members: [Person(id: 'a', name: 'Ada')],
    );
    GroupMessage from(String sender) => GroupMessage.fromRow(
      {'id': '1', 'sender_id': sender, 'body': 'Hi', 'created_at': created},
      group: group,
      myId: 'me',
    );

    expect(from('a').senderName, 'Ada');
    expect(from('me').isMine, isTrue);
    expect(from('gone').senderName, 'Former member');
  });
}
