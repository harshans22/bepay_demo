import 'package:demo_application/features/wallets/presentation/bloc/bloc_event.dart';
import 'package:demo_application/features/wallets/presentation/bloc/bloc_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';


class ActionTabBloc extends Bloc<ActionTabEvent, ActionTabState> {
  static const List<String> actions = ['Receive', 'Send', 'Swap', 'Buy'];

  ActionTabBloc() : super(const ActionTabInitial()) {
    on<ActionTabSelected>(_onActionTabSelected);
    on<ActionTabReset>(_onActionTabReset);
  }

  Future<void> _onActionTabSelected(
    ActionTabSelected event,
    Emitter<ActionTabState> emit,
  ) async {
    try {
      // Emit loading state
      emit(ActionTabLoading(selectedIndex: event.index));
      
      // Add haptic feedback
      HapticFeedback.selectionClick();
      
      // Simulate some processing time (e.g., API call)
      await Future.delayed(const Duration(milliseconds: 200));
      
      // Validate index
      if (event.index < 0 || event.index >= actions.length) {
        emit(ActionTabError(
          message: 'Invalid action index: ${event.index}',
          selectedIndex: state is ActionTabUpdated 
            ? (state as ActionTabUpdated).selectedIndex 
            : 0,
        ));
        return;
      }
      
      // Emit updated state
      emit(ActionTabUpdated(
        selectedIndex: event.index,
        selectedAction: event.action,
      ));
      
      print('BLoC: Selected action: ${event.action} at index ${event.index}');
      
    } catch (e) {
      emit(ActionTabError(
        message: 'Failed to select action: $e',
        selectedIndex: state is ActionTabUpdated 
          ? (state as ActionTabUpdated).selectedIndex 
          : 0,
      ));
    }
  }

  Future<void> _onActionTabReset(
    ActionTabReset event,
    Emitter<ActionTabState> emit,
  ) async {
    emit(const ActionTabInitial());
  }

  // Helper method to get current selected index
  int get currentSelectedIndex {
    if (state is ActionTabUpdated) {
      return (state as ActionTabUpdated).selectedIndex;
    } else if (state is ActionTabInitial) {
      return (state as ActionTabInitial).selectedIndex;
    } else if (state is ActionTabLoading) {
      return (state as ActionTabLoading).selectedIndex;
    } else if (state is ActionTabError) {
      return (state as ActionTabError).selectedIndex;
    }
    return 0;
  }

  // Helper method to get current selected action
  String get currentSelectedAction {
    if (state is ActionTabUpdated) {
      return (state as ActionTabUpdated).selectedAction;
    }
    return actions[0];
  }
}