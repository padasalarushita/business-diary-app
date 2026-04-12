import 'package:flutter_bloc/flutter_bloc.dart';

abstract class NavEvent {}

class TabChanged extends NavEvent {
  final int index;
  TabChanged(this.index);
}

class NavState {
  final int index;
  NavState(this.index);
}

class NavBloc extends Bloc<NavEvent, NavState> {
  NavBloc() : super(NavState(0)) { // શરૂઆતમાં Index 0 (Home) રહેશે
    on<TabChanged>((event, emit) {
      emit(NavState(event.index));
    });
  }
}