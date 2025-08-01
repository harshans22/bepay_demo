import 'package:equatable/equatable.dart';

abstract class ActionTabEvent extends Equatable {
  const ActionTabEvent();

  @override
  List<Object> get props => [];
}

class ActionTabSelected extends ActionTabEvent {
  final int index;
  final String action;

  const ActionTabSelected({required this.index, required this.action});

  @override
  List<Object> get props => [index, action];
}

class ActionTabReset extends ActionTabEvent {}