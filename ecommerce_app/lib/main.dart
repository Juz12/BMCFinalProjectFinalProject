import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';

const Color kDeepNavy = Color(0xFF0A1A2F);
const Color kElectricBlue = Color(0xFF007BFF);
const Color kNeonOrange = Color(0xFFFF8C42);
const Color kBrightYellow = Color(0xFFFFD54F);
const Color kPureWhite = Color(0xFFFFFFFF);

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
  final cartProvider = CartProvider();
  cartProvider.initializeAuthListener();
  FlutterNativeSplash.remove();

  runApp(
    ChangeNotifierProvider.value(
      value: cartProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital Comics & Manga Shop',
      theme: ThemeData(
        scaffoldBackgroundColor: kDeepNavy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kElectricBlue,
          primary: kElectricBlue,
          secondary: kNeonOrange,
          surface: kDeepNavy,
          onPrimary: kPureWhite,
          onSecondary: kPureWhite,
          onSurface: kPureWhite,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kDeepNavy,
          foregroundColor: kBrightYellow,
          titleTextStyle: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: kBrightYellow,
          ),
          iconTheme: IconThemeData(color: kBrightYellow),
        ),
        textTheme: GoogleFonts.robotoMonoTextTheme(
          Theme.of(context).textTheme,
        ).apply(
          bodyColor: kPureWhite,
          displayColor: kPureWhite,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white10,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: kElectricBlue.withOpacity(0.6)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kNeonOrange, width: 2),
          ),
          labelStyle: const TextStyle(color: kBrightYellow),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kElectricBlue,
            foregroundColor: kPureWhite,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            shadowColor: kNeonOrange.withOpacity(0.5),
            elevation: 6,
          ),
        ),
        useMaterial3: true,
      ),
      home: const AuthWrapper(),
    );
  }
}