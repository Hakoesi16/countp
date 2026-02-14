import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

part 'countcubit_state.dart';

class CountcubitCubit extends Cubit<CountcubitState> {
  CountcubitCubit() : super(Logininitial());
  Future<void>getdata()async{
    emit(Loginloading());
    try{
      final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts/1"));
      if(response.statusCode==200){
        final data=jsonDecode(response.body);
        emit(Loginsuccess(data["title"]));
      }else{
        emit(Loginerror("Erreur of service"));
      }
    }catch(e){
      emit(Loginerror("Erreur try against"));
    }
  }
  // Future<void>login(String email, String password)async{
  //   emit(Loginloading());
  //   try {
  //     final response = await http.post(
  //       Uri.parse("https://example.com/api/login"),
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({
  //         "email": email,
  //         "password": password,
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       emit(Loginsuccess(data["name"]));
  //     } else {
  //       final data = jsonDecode(response.body);
  //       emit(Loginerror(data["message"]));
  //     }
  //   } catch (e) {
  //     emit(Loginerror("Erreur try against"));
  //   }
  // }
 }
