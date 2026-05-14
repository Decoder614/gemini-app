import 'package:flutter/cupertino.dart';
import 'package:gemini_app/app.dart';
import 'package:gemini_app/providers/gemini_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<GeminiProvider>(
          create: (_) => GeminiProvider(),
        ),
      ],
      child: GeminiApp(),
    ),
  );
}
