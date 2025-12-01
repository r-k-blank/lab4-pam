import '../../domain/entities/course.dart';

/// Model-ul Course din Data Layer
/// Extinde entitatea și adaugă funcționalitate de serializare/deserializare
class CourseModel extends Course {
  const CourseModel({
    required String id,
    required String title,
    required String institute,
    required double rating,
    required String image,
    double? progress,
    int? price,
    String? duration,
    int? lectures,
    String? certification,
    List<String>? skills,
    String? description,
    int? enrolledStudents,
  }) : super(
    id: id,
    title: title,
    institute: institute,
    rating: rating,
    image: image,
    progress: progress,
    price: price,
    duration: duration,
    lectures: lectures,
    certification: certification,
    skills: skills,
    description: description,
    enrolledStudents: enrolledStudents,
  );

  /// Factory method pentru a crea CourseModel din JSON
  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Unknown Title',
      institute: json['institute']?.toString() ?? 'Unknown Institute',
      rating: _parseDouble(json['rating']),
      image: json['image']?.toString() ?? '',
      progress: json['progress'] != null ? _parseDouble(json['progress']) / 100 : null,
      price: _parseInt(json['price']),
      duration: json['duration']?.toString(),
      lectures: _parseInt(json['lectures']),
      certification: json['certification']?.toString(),
      skills: _parseSkills(json['skills']),
      description: json['description']?.toString(),
      enrolledStudents: _parseInt(json['enrolledStudents']),
    );
  }

  /// Helper pentru a converti valori în double
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  /// Helper pentru a converti valori în int
  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }

  /// Helper pentru a parsa lista de skills
  static List<String>? _parseSkills(dynamic value) {
    if (value == null) return null;
    if (value is List) {
      return value
          .where((item) => item != null)
          .map((item) => item.toString())
          .toList();
    }
    return null;
  }

  /// Convertește CourseModel în JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'institute': institute,
      'rating': rating,
      'image': image,
      'progress': progress != null ? progress! * 100 : null,
      'price': price,
      'duration': duration,
      'lectures': lectures,
      'certification': certification,
      'skills': skills,
      'description': description,
      'enrolledStudents': enrolledStudents,
    };
  }
}