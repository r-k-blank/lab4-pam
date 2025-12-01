
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/course_model.dart';

/// Data Source pentru a obține date de la API
abstract class CourseRemoteDataSource {
  Future<Map<String, dynamic>> getFeedData();
  Future<Map<String, dynamic>> getCourseDetails(String courseId);
}

class CourseRemoteDataSourceImpl implements CourseRemoteDataSource {
  final ApiClient apiClient;

  CourseRemoteDataSourceImpl({required this.apiClient});

  get user => null;

  @override
  Future<Map<String, dynamic>> getFeedData() async {
    try {
      final response = await apiClient.get(ApiConstants.feedEndpoint);

      print('📥 Raw API Response: ${response.keys}');

      // API-ul poate returna datele direct sau wrapped în 'data'
      final data = response['data'] ?? response;

      // // Parse User cu verificare defensivă
      // UserModel? user;
      // if (data['user'] != null) {
      //   try {
      //     if (data['user'] is Map<String, dynamic>) {
      //       user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
      //       print('✅ User parsed: ${user.name}');
      //     }
      //   } catch (e) {
      //     print('⚠️ Error parsing user: $e');
      //   }
      // }

      // Parse Continue Watching
      List<CourseModel> continueWatching = [];
      if (data['continueWatching'] != null && data['continueWatching'] is List) {
        try {
          continueWatching = (data['continueWatching'] as List)
              .where((item) => item != null && item is Map<String, dynamic>)
              .map((json) {
            try {
              return CourseModel.fromJson(json as Map<String, dynamic>);
            } catch (e) {
              print('⚠️ Error parsing continueWatching item: $e');
              return null;
            }
          })
              .where((course) => course != null)
              .cast<CourseModel>()
              .toList();
          print('✅ Parsed ${continueWatching.length} continueWatching courses');
        } catch (e) {
          print('⚠️ Error parsing continueWatching list: $e');
        }
      }

      // Parse Suggestions
      List<CourseModel> suggestions = [];
      if (data['suggestions'] != null && data['suggestions'] is List) {
        try {
          suggestions = (data['suggestions'] as List)
              .where((item) => item != null && item is Map<String, dynamic>)
              .map((json) {
            try {
              return CourseModel.fromJson(json as Map<String, dynamic>);
            } catch (e) {
              print('⚠️ Error parsing suggestion item: $e');
              return null;
            }
          })
              .where((course) => course != null)
              .cast<CourseModel>()
              .toList();
          print('✅ Parsed ${suggestions.length} suggestion courses');
        } catch (e) {
          print('⚠️ Error parsing suggestions list: $e');
        }
      }

      // Parse Top Courses
      List<CourseModel> topCourses = [];
      if (data['topCourses'] != null && data['topCourses'] is List) {
        try {
          topCourses = (data['topCourses'] as List)
              .where((item) => item != null && item is Map<String, dynamic>)
              .map((json) {
            try {
              return CourseModel.fromJson(json as Map<String, dynamic>);
            } catch (e) {
              print('⚠️ Error parsing topCourse item: $e');
              return null;
            }
          })
              .where((course) => course != null)
              .cast<CourseModel>()
              .toList();
          print('✅ Parsed ${topCourses.length} top courses');
        } catch (e) {
          print('⚠️ Error parsing topCourses list: $e');
        }
      }

      // Parse Categories
      List<Map<String, String>> categories = [];
      if (data['categories'] != null && data['categories'] is List) {
        try {
          categories = (data['categories'] as List)
              .where((item) => item != null)
              .map((cat) {
            if (cat is Map) {
              return {
                'id': cat['id']?.toString() ?? '',
                'name': cat['name']?.toString() ?? '',
              };
            }
            return {'id': '', 'name': ''};
          })
              .where((cat) => cat['name']!.isNotEmpty)
              .toList();
          print('✅ Parsed ${categories.length} categories');
        } catch (e) {
          print('⚠️ Error parsing categories: $e');
        }
      }

      return {
        'user': user,
        'continueWatching': continueWatching,
        'suggestions': suggestions,
        'topCourses': topCourses,
        'categories': categories,
      };
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e, stackTrace) {
      print('❌ Fatal error in getFeedData: $e');
      print('Stack trace: $stackTrace');
      throw ServerException('Failed to parse feed data: ${e.toString()}');
    }
  }

  @override
  Future<Map<String, dynamic>> getCourseDetails(String courseId) async {
    try {
      final endpoint = '${ApiConstants.detailsEndpoint}?id=$courseId';
      print('🌐 API Request: ${ApiConstants.baseUrl}$endpoint');

      final response = await apiClient.get(endpoint);

      print('📥 Course Details Response keys: ${response.keys}');
      print('📥 Response data: ${response.toString().substring(0, response.toString().length > 200 ? 200 : response.toString().length)}...');

      // API-ul poate returna datele direct sau wrapped în 'data'
      final data = response['data'] ?? response;

      // Parse Course
      CourseModel? course;
      if (data['course'] != null) {
        try {
          if (data['course'] is Map<String, dynamic>) {
            course = CourseModel.fromJson(data['course'] as Map<String, dynamic>);
            print('✅ Course details parsed: ${course.title}');
          }
        } catch (e) {
          print('⚠️ Error parsing course: $e');
        }
      }

      // Parse Related Courses
      List<CourseModel> relatedCourses = [];
      if (data['relatedCourses'] != null && data['relatedCourses'] is List) {
        try {
          relatedCourses = (data['relatedCourses'] as List)
              .where((item) => item != null && item is Map<String, dynamic>)
              .map((json) {
            try {
              return CourseModel.fromJson(json as Map<String, dynamic>);
            } catch (e) {
              print('⚠️ Error parsing related course: $e');
              return null;
            }
          })
              .where((course) => course != null)
              .cast<CourseModel>()
              .toList();
          print('✅ Parsed ${relatedCourses.length} related courses');
        } catch (e) {
          print('⚠️ Error parsing relatedCourses list: $e');
        }
      }

      return {
        'course': course,
        'relatedCourses': relatedCourses,
      };
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e, stackTrace) {
      print('❌ Fatal error in getCourseDetails: $e');
      print('Stack trace: $stackTrace');
      throw ServerException('Failed to parse course details: ${e.toString()}');
    }
  }
}