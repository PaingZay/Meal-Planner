part of 'home_entry_bloc.dart';

sealed class HomeEntryState {}

final class HomeEntryInitial extends HomeEntryState {}

final class TabChangedState extends HomeEntryState {}

final class UserLoadedState extends HomeEntryState {}
