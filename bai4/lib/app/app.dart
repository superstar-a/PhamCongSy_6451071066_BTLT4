import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view/appointment_view.dart';
import '../viewmodel/appointment_viewmodel.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppointmentViewModel(),
      child: MaterialApp(
        title: 'Bài 4 - Đặt lịch hẹn',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
          useMaterial3: true,
        ),
        home: const AppointmentView(),
      ),
    );
  }
}
