import 'package:calendar_todo/Splash_Screen.dart';
import 'package:calendar_todo/home_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ========== Login Status check ==========
  Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isLoggedIn") ?? false;
  }

  bool loggedIn = await checkLoginStatus();

  // ========== Screen Orientation ==========
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  runApp(MyApp(logged_In: loggedIn));
}

class MyApp extends StatelessWidget {
  final bool? logged_In;
  MyApp({this.logged_In});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(423, 948),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: "Calendar ToDo List",
          debugShowCheckedModeBanner: false,
          theme: ThemeData(primarySwatch: Colors.blue, textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp)),
          builder: (context, child) {
            final mediaQueryData = MediaQuery.of(context);
            return MediaQuery(data: mediaQueryData.copyWith(textScaler: const TextScaler.linear(1)), child: child!);
          },

          // ========== IMPORTANT ==========
          // If already logged in → go to Home otherwise Splash
          home: logged_In == true ? Home_Screen() : Splash_Screen(),
        );
      },
    );
  }
}
