part of 'countcubit_cubit.dart';

@immutable
class CountcubitState {
}
class Logininitial extends CountcubitState {
}
class Loginloading extends CountcubitState {

}
class Loginsuccess extends CountcubitState {
  String name;
  Loginsuccess(this.name);

}
class Loginerror extends CountcubitState {
  final String titre;
  Loginerror(this.titre);

}