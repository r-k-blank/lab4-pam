import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../domain/entities/course.dart';
import '../controllers/course_detail_controller.dart';
import '../widgets/course_info_row.dart';
import '../widgets/skill_chip.dart';

/// Ecranul de detalii al cursului - actualizat pentru Clean Architecture
class CourseDetailScreen extends StatefulWidget {
  final Course course;

  const CourseDetailScreen({Key? key, required this.course}) : super(key: key);

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  late final CourseDetailController controller;

  @override
  void initState() {
    super.initState();
    // Obține controllerul din GetX DI
    controller = Get.find<CourseDetailController>();
    // Încarcă detaliile cursului o singură dată, cu fallback la datele existente
    print('🔍 Loading course details for: ${widget.course.id} - ${widget.course.title}');
    controller.loadCourseDetails(widget.course.id, widget.course);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: Colors.teal),
          );
        }

        final courseData = controller.course.value ?? widget.course;

        return SafeArea(
          child: Column(
            children: [
              _buildHeader(context, controller, courseData),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitleSection(courseData),
                      SizedBox(height: 25),
                      _buildCourseDetailsBox(courseData),
                      SizedBox(height: 25),

                      if (courseData.lectures != null)
                        CourseInfoRow(
                          icon: Icons.play_circle_outline,
                          title: 'Lectures',
                          value: '${courseData.lectures}+ Lectures',
                        ),
                      SizedBox(height: 15),

                      if (courseData.duration != null)
                        CourseInfoRow(
                          icon: Icons.access_time,
                          title: 'Learning Time',
                          value: courseData.duration!,
                        ),
                      SizedBox(height: 15),

                      if (courseData.certification != null)
                        CourseInfoRow(
                          icon: Icons.card_membership,
                          title: 'Certification',
                          value: courseData.certification!,
                        ),
                      SizedBox(height: 25),

                      if (courseData.skills != null &&
                          courseData.skills!.isNotEmpty)
                        _buildSkillsSection(courseData.skills!),

                      // Related Courses Section
                      if (controller.relatedCourses.isNotEmpty) ...[
                        SizedBox(height: 25),
                        _buildRelatedCoursesSection(controller),
                      ],
                    ],
                  ),
                ),
              ),
              _buildEnrollButton(controller),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHeader(
      BuildContext context, CourseDetailController controller, Course courseData) {
    return Container(
      height: 250,
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        image: courseData.image.isNotEmpty
            ? DecorationImage(
                image: NetworkImage(courseData.image),
                fit: BoxFit.cover,
                onError: (error, stackTrace) {
                  print('❌ Error loading header image: $error');
                },
              )
            : null,
        color: courseData.image.isEmpty ? Colors.grey[300] : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
              Obx(() => GestureDetector(
                onTap: controller.toggleBookmark,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    controller.isBookmarked.value
                        ? Icons.bookmark
                        : Icons.bookmark_outline,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection(Course courseData) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                courseData.title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),
              Text(
                courseData.institute,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 8),
              if (courseData.enrolledStudents != null)
                Row(
                  children: [
                    Icon(
                      Icons.people,
                      color: Colors.teal,
                      size: 16,
                    ),
                    SizedBox(width: 4),
                    Text(
                      '${(courseData.enrolledStudents! / 1000).toStringAsFixed(1)}k students already enrolled',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        if (courseData.price != null)
          Text(
            '\$${courseData.price}',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
      ],
    );
  }

  Widget _buildCourseDetailsBox(Course courseData) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.teal.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Course Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          if (courseData.description != null)
            Text(
              courseData.description!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
          SizedBox(height: 8),
          Text(
            'Read More...',
            style: TextStyle(
              fontSize: 14,
              color: Colors.teal,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection(List<String> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 15),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: skills.map((skill) => SkillChip(skill: skill)).toList(),
        ),
      ],
    );
  }

  Widget _buildRelatedCoursesSection(CourseDetailController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Related Courses',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 15),
        Container(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.relatedCourses.length,
            itemBuilder: (context, index) {
              final relatedCourse = controller.relatedCourses[index];
              return GestureDetector(
                onTap: () {
                  // Navigate to the related course details
                  Get.off(() => CourseDetailScreen(course: relatedCourse));
                },
                child: Container(
                  width: 160,
                  margin: EdgeInsets.only(right: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius:
                        BorderRadius.vertical(top: Radius.circular(15)),
                        child: Image.network(
                          relatedCourse.image,
                          height: 110,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              relatedCourse.title,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4),
                            Text(
                              relatedCourse.institute,
                              style: TextStyle(
                                fontSize: 9,
                                color: Colors.grey[600],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEnrollButton(CourseDetailController controller) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: controller.enrollCourse,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'ENROLL NOW',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}