import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view/personal_info_view.dart';
import '../viewmodel/personal_info_viewmodel.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PersonalInfoViewModel(),
      child: MaterialApp(
        title: 'Bài 2 - Thông tin cá nhân',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        home: const PersonalInfoView(),
      ),
    );
  }
}
