import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../repositories/course_repository.dart';

/// Use Case pentru a obține datele feed-ului
/// Încapsulează logica de business
class GetFeedData {
  final CourseRepository repository;

  GetFeedData(this.repository);

  Future<Either<Failure, Map<String, dynamic>>> call() async {
    return await repository.getFeedData();
  }
}