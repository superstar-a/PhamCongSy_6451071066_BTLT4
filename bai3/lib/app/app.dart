import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view/survey_view.dart';
import '../viewmodel/survey_viewmodel.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SurveyViewModel(),
      child: MaterialApp(
        title: 'Bài 3 - Khảo sát',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
        ),
        home: const SurveyView(),
      ),
    );
  }
}
