class Meal {
  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final String area;
  final List<String> ingredients;
  final String instructions;

  final String emoji;

  const Meal({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.area,
    this.ingredients = const [],
    this.instructions = '',
    this.emoji = '🍽️',
  });

  bool get isMine => id.startsWith('my_');

  String get subtitle =>
      [category, area].where((s) => s.isNotEmpty).join(' • ');
}
