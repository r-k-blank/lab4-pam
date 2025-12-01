/// Entitatea Course din Domain Layer
/// Reprezintă structura pură a datelor, independentă de API
class Course {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final double? progress;
  final int? price;
  final String? duration;
  final int? lectures;
  final String? certification;
  final List<String>? skills;
  final String? description;
  final int? enrolledStudents;

  const Course({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    this.progress,
    this.price,
    this.duration,
    this.lectures,
    this.certification,
    this.skills,
    this.description,
    this.enrolledStudents,
  });
}