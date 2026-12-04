/// The six fixed Hi Six themes, used for posts, emotion logs and filters.
enum HiSixTheme {
  love('Love'),
  gratitude('Gratitude'),
  apology('Apology'),
  appreciation('Appreciation'),
  mindfulness('Mindfulness'),
  thankYou('Thank you');

  const HiSixTheme(this.label);

  final String label;
}
