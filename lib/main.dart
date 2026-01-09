import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/place_controller.dart';
import 'controllers/auth_controller.dart';
import 'views/login_view.dart';

void main() {
  debugPrint('App iniciada');
  runApp(const TourSVApp());
}

class TourSVApp extends StatelessWidget {
  const TourSVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PlaceController()),
        ChangeNotifierProvider(create: (_) => AuthController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TourSV',
        home: const LoginView(),
      ),
    );
  }
}
