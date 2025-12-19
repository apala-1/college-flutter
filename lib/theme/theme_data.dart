import 'package:flutter/material.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily: 'OpenSans Bold',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontFamily: 'OpenSans Bold',
            ),
            backgroundColor: Colors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5)
            ),
          ),
        ),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          color: const Color.fromARGB(255, 249, 138, 175),
          elevation: 4,
          shadowColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          
        )
      );
}