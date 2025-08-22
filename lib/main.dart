import 'package:flutter/material.dart';
import 'core/themes.dart';
import 'presentation/navigation/app_router.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await SessionService.init();
  // await AWSService.init();
  // await VoiceService.init();
  // await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      // navigatorObservers: [AppRouteObserver()],
    );
  }
}
