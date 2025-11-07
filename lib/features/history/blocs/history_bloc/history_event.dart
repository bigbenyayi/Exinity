part of 'history_bloc.dart';

abstract class HistoryEvent {
  const HistoryEvent();
}

class ChangeTimeFrameEvent extends HistoryEvent {
  final TimeFrame _timeFrame;

  const ChangeTimeFrameEvent({required TimeFrame timeFrame}) : _timeFrame = timeFrame;
}

class _LoadCandlesEvent extends HistoryEvent {
  const _LoadCandlesEvent();
}

class IncrementPageEvent extends HistoryEvent {
  const IncrementPageEvent();
}

class DecrementPageEvent extends HistoryEvent {
  const DecrementPageEvent();
}

class ResetErrorMessageEvent extends HistoryEvent {
  const ResetErrorMessageEvent();
}