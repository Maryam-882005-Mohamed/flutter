import 'package:bloc/bloc.dart';
import 'counterState.dart';

class CounterLogic extends Cubit<CounterState>{
  CounterLogic():super(InitC());

  int c=10;

  void PCounter(){
    c++;
    emit(PC());
  }

  void MCounter(){
    c--;
    emit(MC());
  }

  void RCounter(){
    c=0;
    emit(RC());
  }
}