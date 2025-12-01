/// Entitatea User din Domain Layer
class User {
  final String name;
  final int notifications;

  const User({
    required this.name,
    required this.notifications,
  });
}