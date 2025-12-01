import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/header_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/continue_course_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/suggestion_card.dart';
import '../widgets/top_course_card.dart';

/// Ecranul Home care afișează toate secțiunile principale
/// Folosește GetX pentru state management
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Obține controllerul din GetX DI (nu crea unul nou!)
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      body: Obx(() {
        // Afișează un loading indicator în timp ce datele se încarcă
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: Colors.teal,
            ),
          );
        }

        // Afișează conținutul principal după ce datele sunt încărcate
        return SafeArea(
          child: RefreshIndicator(
            onRefresh: controller.refreshData, // Pull to refresh
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(), // Pentru pull to refresh
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header cu salutul și notificările
                    HeaderWidget(user: controller.user.value),
                    SizedBox(height: 20),

                    // Bara de căutare
                    SearchBarWidget(),
                    SizedBox(height: 30),

                    // Secțiunea "Continue Watching"
                    _buildContinueWatchingSection(controller),
                    SizedBox(height: 30),

                    // Secțiunea cu categorii
                    _buildCategoriesSection(controller),
                    SizedBox(height: 30),

                    // Secțiunea cu sugestii
                    _buildSuggestionsSection(controller),
                    SizedBox(height: 30),

                    // Secțiunea cu top cursuri
                    _buildTopCoursesSection(controller),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  /// Construiește secțiunea "Continue Watching"
  Widget _buildContinueWatchingSection(HomeController controller) {
    return Obx(() {
      if (controller.continueWatchingCourses.isEmpty) {
        return SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Continue Watching',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 15),
          ...controller.continueWatchingCourses.map(
                (course) => ContinueCourseCard(course: course),
          ).toList(),
        ],
      );
    });
  }

  /// Construiește secțiunea cu categorii
  Widget _buildCategoriesSection(HomeController controller) {
    return Obx(() {
      if (controller.categories.isEmpty) {
        return SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: controller.categories.map((category) {
                return CategoryChip(
                  category: category['name']!,
                  isSelected: controller.selectedCategory.value == category['name'],
                  onTap: () => controller.selectCategory(category['name']!),
                );
              }).toList(),
            ),
          ),
        ],
      );
    });
  }

  /// Construiește secțiunea cu sugestii
  Widget _buildSuggestionsSection(HomeController controller) {
    return Obx(() {
      if (controller.suggestedCourses.isEmpty) {
        return SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Suggestions for You',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Container(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.suggestedCourses.length,
              itemBuilder: (context, index) {
                return SuggestionCard(
                  course: controller.suggestedCourses[index],
                );
              },
            ),
          ),
        ],
      );
    });
  }

  /// Construiește secțiunea cu top cursuri
  Widget _buildTopCoursesSection(HomeController controller) {
    return Obx(() {
      if (controller.topCourses.isEmpty) {
        return SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Courses',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Container(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.topCourses.length,
              itemBuilder: (context, index) {
                return TopCourseCard(
                  course: controller.topCourses[index],
                );
              },
            ),
          ),
        ],
      );
    });
  }
}