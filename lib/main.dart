import 'package:countt/cubit/countcubit_cubit.dart';
import 'package:countt/splage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //   return BlocProvider(
  //     create: (context) => CountcubitCubit(),
  //     child: const MaterialApp(
  //       debugShowCheckedModeBanner: false,
  //       home: MyHomePage( ),
  //     ),
  //   );
  // }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key});
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<CountcubitCubit, CountcubitState>(
//     builder: (context, state) {
//     return Scaffold(
//     appBar: AppBar(title: Text("Counter with Cubit")),
//     body: Center(
//     child: Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children:[
//         if (state is Logininitial)
//            const CircularProgressIndicator(),
//       if (state is Loginsuccess)
//            Text("hello ${state.name}"),
//       if (state is Loginerror)
//          Text(state.titre, style: TextStyle(color: Colors.red)),
//
//       ElevatedButton(
//       onPressed: () {
//       context.read<CountcubitCubit>().getdata();
//       },
//       child: Text("Get User"),
//       ),
//     ],
//     ),
//     ),
//     );
//     });
//   }
// }

