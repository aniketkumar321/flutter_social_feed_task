import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'data/db/app_database.dart';
import 'data/repositories/post_repository.dart';
import 'data/services/api_service.dart';
import 'modules/auth/auth_controller.dart';
import 'modules/auth/login_page.dart';
import 'modules/feed/feed_controller.dart';
import 'modules/feed/feed_page.dart';
import 'modules/post_detail/post_detail_controller.dart';
import 'modules/post_detail/post_detail_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.lazyPut<ApiService>(() => ApiService(), fenix: true);
  Get.lazyPut<AppDatabase>(() => AppDatabase(), fenix: true);
  Get.lazyPut<PostRepository>(
    () => PostRepository(
      apiService: Get.find<ApiService>(),
      database: Get.find<AppDatabase>(),
    ),
    fenix: true,
  );
  Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
  Get.lazyPut<FeedController>(
    () => FeedController(repository: Get.find<PostRepository>()),
    fenix: true,
  );
  Get.lazyPut<PostDetailController>(
    () => PostDetailController(apiService: Get.find<ApiService>()),
    fenix: true,
  );

  final authController = Get.find<AuthController>();
  await authController.loadSession();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mini Social Feed',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: authController.isLoggedIn.value ? const FeedPage() : LoginPage(),
        getPages: [
          GetPage(name: AppRoutes.login, page: () => LoginPage()),
          GetPage(name: AppRoutes.home, page: () => const FeedPage()),
          GetPage(
            name: AppRoutes.postDetails,
            page: () => const PostDetailPage(),
          ),
        ],
      ),
    );
  }
}
