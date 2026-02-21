import 'package:chapmoney/app.dart';
import 'package:chapmoney/service_locator.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser le Service Locator
  await ServiceLocator.init();

  runApp(MyApp());
}
