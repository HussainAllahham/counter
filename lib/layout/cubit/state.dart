abstract class CounterStates {}

class CounterInitialState extends CounterStates {}

class CounterChageState extends CounterStates {
  final int count;

  CounterChageState({required this.count});
}
