import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/Community/provider/community_provider.dart';
import 'package:wealthy_heels/views/about_us/controllers/about_providers.dart';
import 'package:wealthy_heels/views/auth/controllers/change_password_provider.dart';
import 'package:wealthy_heels/views/auth/controllers/forgot_password_provider.dart';
import 'package:wealthy_heels/views/auth/controllers/login_provider.dart';
import 'package:wealthy_heels/views/auth/controllers/register_provider.dart';
import 'package:wealthy_heels/views/auth/forgot_password/forget_password.dart';
import 'package:wealthy_heels/views/auth/forgot_password/update_password.dart';
import 'package:wealthy_heels/views/book_consultant/controller/consultant_provider.dart';
import 'package:wealthy_heels/views/book_consultant/controller/session_proivider.dart';
import 'package:wealthy_heels/views/book_detail/controller/book_detail_provider.dart';
import 'package:wealthy_heels/views/history/history_provider.dart';
import 'package:wealthy_heels/views/notification/notifications.dart';
import 'package:wealthy_heels/views/paypal_payment/controller/send_email.dart';
import 'package:wealthy_heels/views/profile/controller/profile_provider.dart';
import 'package:wealthy_heels/views/shop/controller/book_templates_provider.dart';
import 'package:wealthy_heels/views/shop/controller/course_provider.dart';
import 'package:wealthy_heels/views/shop/controller/shop_provider.dart';
import 'package:wealthy_heels/views/splashing/splash_screen.dart';
import 'firebase_options.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print('📩 BG Message: ${message.notification?.title}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationsScreen.initializeGlobalFCMListener();

  // Enable WebView debugging
  await InAppWebViewController.setWebContentsDebuggingEnabled(true);

  // Load environment variables (optional)
  // await dotenv.load(fileName: ".env");

  // ✅ Setup FCM background handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await InAppWebViewController.setWebContentsDebuggingEnabled(true);
  // await dotenv.load(fileName: ".env");

  // ✅ Get and print FCM token
  String? token = await FirebaseMessaging.instance.getToken();
  print('📲 FCM Token: $token');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => ForgotPasswordProvider()),
        ChangeNotifierProvider(create: (_) => ChangePasswordProvider()),
        ChangeNotifierProvider(create: (_) => SessionProvider()),
        // ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => CommunityProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => AboutProvider()),
        ChangeNotifierProvider(create: (_) => ConsultantProvider()),
        ChangeNotifierProvider(create: (_) => BookDetailProvider()),
        ChangeNotifierProvider(create: (_) => ShopProvider()),
        ChangeNotifierProvider(create: (_) => BookTemplateProvider()),
        ChangeNotifierProvider(create: (_) => EmailProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            color: AppColors.white,
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: ThemeData(
              fontFamily: 'modern sans-serif',
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              textTheme: ThemeData.light().textTheme.apply(
                bodyColor: AppColors.lilacColor,
                displayColor: AppColors.lilacColor,
              ),
            ),

            home: child,
          );
        },
        child: const SplashScreen(),
      ),
    );
  }
}
