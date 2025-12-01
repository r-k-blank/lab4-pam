import 'package:get/get.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_feed_data.dart';

/// Controller pentru ecranul Home cu Clean Architecture
class HomeController extends GetxController {
  final GetFeedData getFeedData;

  HomeController({required this.getFeedData});

  // Observables
  var isLoading = true.obs;
  var user = Rx<User?>(null);
  var continueWatchingCourses = <Course>[].obs;
  var suggestedCourses = <Course>[].obs;
  var topCourses = <Course>[].obs;
  var categories = <Map<String, String>>[].obs;
  var selectedCategory = 'Graphic Design'.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  /// Încarcă datele folosind use case
  Future<void> loadData() async {
    try {
      isLoading.value = true;

      final result = await getFeedData();

      result.fold(
            (failure) {
          Get.snackbar(
            'Error',
            failure.message,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Get.theme.colorScheme.error,
            colorText: Get.theme.colorScheme.onError,
          );
        },
            (data) {
          // Actualizează datele
          if (data['user'] != null) {
            user.value = data['user'] as User;
          }

          if (data['continueWatching'] != null) {
            continueWatchingCourses.value = data['continueWatching'] as List<Course>;
          }

          if (data['suggestions'] != null) {
            suggestedCourses.value = data['suggestions'] as List<Course>;
          }

          if (data['topCourses'] != null) {
            topCourses.value = data['topCourses'] as List<Course>;
          }

          if (data['categories'] != null) {
            categories.value = (data['categories'] as List)
                .map((cat) => {
              'id': cat['id'].toString(),
              'name': cat['name'].toString(),
            })
                .toList();
          }
        },
      );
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

  /// Schimbă categoria selectată
  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  /// Refresh datele
  Future<void> refreshData() async {
    await loadData();
  }
}