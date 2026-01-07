class MotivationalQuotesHelper {
  MotivationalQuotesHelper._();

  static const List<String> quotes = [
    'Stay focused, you got this! 💪',
    'Every minute counts! ⏱️',
    'You are making progress! ✨',
    'Keep going, you\'re doing great! 🚀',
    'Focus leads to success! 🎯',
    'Small steps, big results! 🌟',
    'Your dedication is inspiring! 🔥',
  ];

  static String getRandomQuote() {
    final quoteIndex = DateTime.now().millisecond % quotes.length;
    return quotes[quoteIndex];
  }
}
