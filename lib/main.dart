import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// আপনার তৈরি করা ফাইলগুলোর নাম অনুযায়ী ইম্পোর্ট করুন
import 'pages/splash_screen.dart';

void main() async {
  // ১. ফ্লাটার বাইন্ডিং নিশ্চিত করা
  WidgetsFlutterBinding.ensureInitialized();

  // ২. Supabase ইনিশিয়ালাইজ করা
  // এখানে আপনার প্রজেক্টের আসল URL এবং Key দিন
  await Supabase.initialize(
    url: 'https://yrhuopwdpmakjoqfrsmq.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlyaHVvcHdkcG1ha2pvcWZyc21xIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjcxNTQ4NTksImV4cCI6MjA4MjczMDg1OX0.o0iTorc8uFfnfpO5sXmmqot4qbIYfgwl9Ujbf87BCGI',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quick Note App',

      // ৩. অ্যাপের থিম কালার সেটআপ (মডার্ন UI এর জন্য)
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: Colors.lightBlue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.lightBlue,
          primary: Colors.lightBlue,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // ৪. প্রথম পেজ হিসেবে SplashScreen সেট করা
      home: const SplashScreen(),
    );
  }
}
