/// The six fixed Hi Six themes, used for posts, emotion logs and filters.
enum HiSixTheme {
  love('Love', 'Warmth and care for the people closest to you.'),
  gratitude(
    'Gratitude',
    'Feeling thankful for what you have and who is in your life.',
  ),
  apology('Apology', 'Owning a mistake and wanting to make things right.'),
  appreciation(
    'Appreciation',
    'Recognising the value of a person, a moment or an effort.',
  ),
  mindfulness('Mindfulness', 'Being calm and present in the moment.'),
  thankYou('Thank you', 'Telling someone that what they did mattered.');

  const HiSixTheme(this.label, this.meaning);

  final String label;

  /// A short plain-language definition, shown in the colour guide.
  final String meaning;
}
