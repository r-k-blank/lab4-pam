import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/course.dart';
import '../../domain/usecases/get_course_details.dart';

/// Controller pentru ecranul de detalii cu Clean Architecture
class CourseDetailController extends GetxController {
  final GetCourseDetails getCourseDetails;

  CourseDetailController({required this.getCourseDetails});

  // Observables
  var isLoading = true.obs;
  var course = Rx<Course?>(null);
  var isBookmarked = false.obs;
  var relatedCourses = <Course>[].obs;

  String? _lastLoadedCourseId;

  /// Încarcă detaliile cursului
  Future<void> loadCourseDetails(String courseId, Course fallbackCourse) async {
    try {
      isLoading.value = true;
      print('📡 CourseDetailController: Loading details for courseId=$courseId');
      print('📦 Fallback course: ${fallbackCourse.title} (id: ${fallbackCourse.id})');

      final result = await getCourseDetails(courseId);

      result.fold(
            (failure) {
          print('❌ API failed, using fallback course data');
          // API failed - use the fallback course data
          course.value = fallbackCourse;
          relatedCourses.value = [];

          Get.snackbar(
            'Note',
            'Using cached course data',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.orange,
            colorText: Colors.white,
            duration: Duration(seconds: 2),
          );
        },
            (data) {
          if (data['course'] != null) {
            final apiCourse = data['course'] as Course;
            print('✅ API returned: ${apiCourse.title} (id: ${apiCourse.id})');

            // Check if API returned the wrong course (backend bug)
            if (apiCourse.id != courseId) {
              print('⚠️ API BUG: Requested $courseId but got ${apiCourse.id}');
              print('🔄 Using fallback course data instead');
              course.value = fallbackCourse;
            } else {
              course.value = apiCourse;
            }
          } else {
            print('⚠️ No course data received, using fallback');
            course.value = fallbackCourse;
          }

          if (data['relatedCourses'] != null) {
            relatedCourses.value = data['relatedCourses'] as List<Course>;
            print('✅ Related courses: ${relatedCourses.length}');
          }
        },
      );

      _lastLoadedCourseId = courseId;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Unexpected error: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Toggle bookmark status
  void toggleBookmark() {
    isBookmarked.value = !isBookmarked.value;
    Get.snackbar(
      isBookmarked.value ? 'Bookmarked' : 'Removed',
      isBookmarked.value
          ? 'Course added to bookmarks'
          : 'Course removed from bookmarks',
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
    );
  }

  /// Înrolează utilizatorul la curs
  void enrollCourse() {
    Get.snackbar(
      'Success',
      'Enrolled successfully!',
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 2),
      backgroundColor: Get.theme.primaryColor,
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }
}