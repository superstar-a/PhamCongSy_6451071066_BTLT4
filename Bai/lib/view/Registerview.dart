import 'package:flutter/material.dart';


class Registerview extend StatelessWidget {
  const Registerview({super.key});

  @override
  State<Registerview> createState() => _RegisterviewState();

}

class _RegisterViewState extends State<Registerview>{
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context){
    final vm = context.watch<RegisterViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      );
  }
}