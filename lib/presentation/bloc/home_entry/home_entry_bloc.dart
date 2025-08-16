import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_entry_events.dart';
part 'home_entry_states.dart';

class HomeEntryBloc
    extends Bloc<HomeEntryEvent, HomeEntryState> {
  int currentTabIndex = 0;

  HomeEntryBloc() : super(HomeEntryInitial()) {
    on<TabChangedEvent>(_onTabChanged);
  }
 
  void _onTabChanged(TabChangedEvent event, Emitter<HomeEntryState> emit) {
    currentTabIndex = event.index;
    emit(TabChangedState());
  }
}