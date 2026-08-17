import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vqlcmtbzsoecimybntag.supabase.co',
    anonKey: 'sb_publishable_FxybHejUgh5I8mtUZl3efQ_uGiEwfvZ',
  );

  runApp(const MyApp());
}