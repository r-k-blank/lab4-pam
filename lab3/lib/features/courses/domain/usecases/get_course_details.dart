import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repositories/course_repository.dart';

/// Use Case pentru a obține detaliile unui curs
class GetCourseDetails {
  final CourseRepository repository;

  GetCourseDetails(this.repository);

  Future<Either<Failure, Map<String, dynamic>>> call(String courseId) async {
    return await repository.getCourseDetails(courseId);
  }
}