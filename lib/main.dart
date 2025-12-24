import 'dart:io';
import 'package:btc_calculator/app/App_Routes.dart';
import 'package:btc_calculator/app/Pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Manually register the platform implementation
  if (Platform.isAndroid) {
    WebViewPlatform.instance ??= AndroidWebViewPlatform();
  } else if (Platform.isIOS) {
    WebViewPlatform.instance ??= WebKitWebViewPlatform();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: AppPages.routes,
      initialRoute: AppRoutes.initial,
    );
  }
}
