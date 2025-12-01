import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

/// Repository interface (contract) din Domain Layer
/// Definește ce operații sunt disponibile
abstract class CourseRepository {
  Future<Either<Failure, Map<String, dynamic>>> getFeedData();
  Future<Either<Failure, Map<String, dynamic>>> getCourseDetails(String courseId);
}