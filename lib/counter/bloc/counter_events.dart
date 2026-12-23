abstract class CounterEvents {}

class IncCounter extends CounterEvents {}

class DecCounter extends CounterEvents {}

class ResetCounter extends CounterEvents {}

class CustomCounter extends CounterEvents {
  final int countValue;
  CustomCounter({required this.countValue});
}
