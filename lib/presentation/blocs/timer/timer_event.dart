import 'package:equatable/equatable.dart';

abstract class TimerEvent extends Equatable {
  const TimerEvent();
  @override
  List<Object?> get props => [];
}

class StartTimer extends TimerEvent {
  final int duration;
  const StartTimer(this.duration);
  @override
  List<Object?> get props => [duration];
}

class TimerTicked extends TimerEvent {
  final int duration;
  const TimerTicked(this.duration);
  @override
  List<Object?> get props => [duration];
}
