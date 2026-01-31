import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/map/bike_map_screen.dart';
import 'screens/booking/booking_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'models/bike_models.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
      ],
      child: MaterialApp(
        title: 'Kerala Bike Rental',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/signup': (context) => const SignupScreen(),
          '/home': (context) => const HomeScreen(),
          '/bike_map': (context) => const BikeMapScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
        onGenerateRoute: (settings) {
          // Fix BikeModel type casting error
          if (settings.name == '/booking') {
            final bike = settings.arguments as BikeModel?; // Proper type casting
            if (bike != null) {
              return MaterialPageRoute(
                builder: (context) => BookingScreen(bike: bike),
              );
            } else {
              // Handle null case - redirect to home or show error
              return MaterialPageRoute(
                builder: (context) => const HomeScreen(),
              );
            }
          }
          return null;
        },
      ),
    );
  }
}
