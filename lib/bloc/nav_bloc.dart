import 'package:flutter_bloc/flutter_bloc.dart';

// ૧. Events: યુઝર શું કરશે? (ટેબ બદલશે)
abstract class NavEvent {}

class TabChanged extends NavEvent {
  final int index;
  TabChanged(this.index);
}

// ૨. State: અત્યારે કયું પેજ ખુલ્લું છે?
class NavState {
  final int index;
  NavState(this.index);
}

// ૩. Bloc: લોજિક
class NavBloc extends Bloc<NavEvent, NavState> {
  NavBloc() : super(NavState(0)) { // શરૂઆતમાં Index 0 (Home) રહેશે
    on<TabChanged>((event, emit) {
      emit(NavState(event.index));
    });
  }
}