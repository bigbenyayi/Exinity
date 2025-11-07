part of 'forex_bloc.dart';

abstract class ForexEvent {
  const ForexEvent();
}

class _LoadForexEvent extends ForexEvent {
  const _LoadForexEvent();
}

class _StreamForexPricesEvent extends ForexEvent {
  const _StreamForexPricesEvent();
}

class _HandlePriceUpdateEvent extends ForexEvent {
  final List<ForexData> _data;

  const _HandlePriceUpdateEvent({required List<ForexData> data}) : _data = data;
}

class IncrementPageEvent extends ForexEvent {
  const IncrementPageEvent();
}

class DecrementPageEvent extends ForexEvent {
  const DecrementPageEvent();
}

class ResetErrorMessageEvent extends ForexEvent {
  const ResetErrorMessageEvent();
}