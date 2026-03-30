import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view/upload_view.dart';
import '../viewmodel/upload_viewmodel.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UploadViewModel(),
      child: MaterialApp(
        title: 'Bài 5 - Upload hồ sơ',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const UploadView(),
      ),
    );
  }
}
