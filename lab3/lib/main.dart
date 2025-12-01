import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

// Core
import 'core/network/api_client.dart';

// Data Layer
import 'features/courses/data/datasources/course_remote_datasource.dart';
import 'features/courses/data/repositories/course_repository_impl.dart';

// Domain Layer
import 'features/courses/domain/repositories/course_repository.dart';
import 'features/courses/domain/usecases/get_feed_data.dart';
import 'features/courses/domain/usecases/get_course_details.dart';

// Presentation Layer
import 'features/courses/presentation/controllers/home_controller.dart';
import 'features/courses/presentation/controllers/course_detail_controller.dart';
import 'features/courses/presentation/screens/main_screen.dart';

void main() {
  setupDependencies();
  runApp(MyApp());
}

/// Configurare DI - de jos în sus (piramidă)
void setupDependencies() {
  print('🔧 Setting up dependencies...');

  // 1️⃣ Nivel 1: HTTP Client (baza piramidei)
  final httpClient = http.Client();
  Get.put(httpClient);
  print('✅ HTTP Client registered');

  // 2️⃣ Nivel 2: API Client (folosește HTTP Client)
  final apiClient = ApiClient(client: httpClient);
  Get.put<ApiClient>(apiClient);
  print('✅ API Client registered');

  // 3️⃣ Nivel 3: Remote Data Source (folosește API Client)
  final remoteDataSource = CourseRemoteDataSourceImpl(apiClient: apiClient);
  Get.put<CourseRemoteDataSource>(remoteDataSource);
  print('✅ Remote Data Source registered');

  // 4️⃣ Nivel 4: Repository (folosește Data Source)
  final repository = CourseRepositoryImpl(remoteDataSource: remoteDataSource);
  Get.put<CourseRepository>(repository);
  print('✅ Repository registered');

  // 5️⃣ Nivel 5: Use Cases (folosesc Repository)
  final getFeedData = GetFeedData(repository);
  final getCourseDetails = GetCourseDetails(repository);
  Get.put(getFeedData);
  Get.put(getCourseDetails);
  print('✅ Use Cases registered');

  // 6️⃣ Nivel 6: Controllers (folosesc Use Cases)
  final homeController = HomeController(getFeedData: getFeedData);
  Get.put(homeController, permanent: true);
  print('✅ Home Controller registered');

  // CourseDetailController - folosește lazyPut cu fenix pentru instanțe fresh
  Get.lazyPut(() => CourseDetailController(getCourseDetails: getCourseDetails), fenix: true);
  print('✅ Course Detail Controller registered (lazy with fenix)');

  print('🎉 All dependencies configured successfully!');
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'E-Learning App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.grey[100],
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.teal,
        ).copyWith(
          error: Colors.red,
          onError: Colors.white,
        ),
      ),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}