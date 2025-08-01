import 'package:equatable/equatable.dart';

abstract class ActionTabState extends Equatable {
  const ActionTabState();

  @override
  List<Object> get props => [];
}

class ActionTabInitial extends ActionTabState {
  final int selectedIndex;

  const ActionTabInitial({this.selectedIndex = 0});

  @override
  List<Object> get props => [selectedIndex];
}

class ActionTabLoading extends ActionTabState {
  final int selectedIndex;

  const ActionTabLoading({required this.selectedIndex});

  @override
  List<Object> get props => [selectedIndex];
}

class ActionTabUpdated extends ActionTabState {
  final int selectedIndex;
  final String selectedAction;

  const ActionTabUpdated({
    required this.selectedIndex,
    required this.selectedAction,
  });

  @override
  List<Object> get props => [selectedIndex, selectedAction];
}

class ActionTabError extends ActionTabState {
  final String message;
  final int selectedIndex;

  const ActionTabError({
    required this.message,
    required this.selectedIndex,
  });

  @override
  List<Object> get props => [message, selectedIndex];
}