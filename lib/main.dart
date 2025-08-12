import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stream_video_flutter/stream_video_flutter.dart';
import 'package:uuid/uuid.dart';
import 'App Guitara/Home/HomeScreen.dart';
import 'Constants/colors.dart';
import 'Constants/constants.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final uuid = const Uuid().v4();
  final client = StreamVideo(
    AppConstants.streamVideoApiKey,
    user: User.regular(userId: 'Superb_Scilla', role: 'admin', name: 'User_$uuid'),
    userToken:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL3Byb250by5nZXRzdHJlYW0uaW8iLCJzdWIiOiJ1c2VyL1N1cGVyYl9TY2lsbGEiLCJ1c2VyX2lkIjoiU3VwZXJiX1NjaWxsYSIsInZhbGlkaXR5X2luX3NlY29uZHMiOjYwNDgwMCwiaWF0IjoxNzU0NTYwNTA1LCJleHAiOjE3NTUxNjUzMDV9.TlXZwq6jxw-KsJYSLZHf8YWDTyDoJicATXffq4wnys0',
  );

  await ScreenUtil.ensureScreenSize();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  runApp(MyApp(client: client));
}

class MyApp extends StatelessWidget {
  final StreamVideo client;

  const MyApp({super.key, required this.client});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Video Call - Guitara',
            theme: ThemeData(
              fontFamily: 'NotoKufiArabic',
              primaryColor: Colors.white,
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: const AppBarTheme(
                scrolledUnderElevation: 0,
                color: Colors.white,
                iconTheme: IconThemeData(color: Colors.black),
                actionsIconTheme: IconThemeData(color: Colors.black),
                elevation: 0,
              ),
              bottomAppBarTheme: const BottomAppBarTheme(
                color: Colors.transparent,
                elevation: 0,
              ),
              colorScheme: ColorScheme.fromSwatch().copyWith(
                primary: AppColors.mainColor3,
                secondary: Colors.white,
                onPrimary: Colors.black,
                background: Colors.white,
              ),
              textSelectionTheme:  TextSelectionThemeData(
                selectionColor: AppColors.mainColor2.withOpacity(0.3),
                cursorColor: AppColors.mainColor1,
                selectionHandleColor: AppColors.mainColor1,
              ),
            ),

            home: HomeScreen(client: client),
          );
        });
  }
}
