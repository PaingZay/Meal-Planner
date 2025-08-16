part of 'home_entry_bloc.dart';

sealed class HomeEntryEvent {}

final class TabChangedEvent extends HomeEntryEvent {
  final int index;
  TabChangedEvent(this.index);
}

