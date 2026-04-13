import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view/register_view.dart';
import '../viewmodel/register_viewmodel.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RegisterViewModel(),
      child: MaterialApp(
        home: const RegisterView(),
      ),
    );
  }
}
