import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fxtm/common/extensions/database_exception_extension.dart';
import 'package:fxtm/features/forex/models/forex_rate/forex_rate.dart';
import 'package:fxtm/features/history/enums/time_frame.dart';
import 'package:fxtm/features/history/models/candle/candle.dart';
import 'package:fxtm/features/history/models/forex_data/forex_data.dart';
import 'package:fxtm/features/history/utils/candle_util.dart';
import 'package:fxtm/features/history/utils/sqflite_util.dart';
import 'package:sqflite/sqflite.dart';

part 'history_bloc.freezed.dart';
part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc({required ForexRate forexRate}) : super(HistoryState(forexRate: forexRate)) {
    on<ChangeTimeFrameEvent>(_changeTimeFrame);
    on<_LoadCandlesEvent>(_loadCandles);
    on<IncrementPageEvent>(_incrementPage);
    on<DecrementPageEvent>(_decrementPage);
    on<ResetErrorMessageEvent>(_resetErrorMessage);
    add(const _LoadCandlesEvent());
  }

  Future<void> _changeTimeFrame(ChangeTimeFrameEvent event, Emitter<HistoryState> emit) async {
    final List<Candle> candles = CandleUtil.aggregateToCandles(state.forexData, event._timeFrame.inMinutes);
    emit(state.copyWith(timeFrame: event._timeFrame, candles: candles, currentPage: 0));
  }

  Future<void> _loadCandles(_LoadCandlesEvent event, Emitter<HistoryState> emit) async {
    try {
      final List<ForexData> forexDataBySymbol = await ForexDatabaseHelper()
          .getForexDataBySymbol(state.forexRate.webSocketSymbol);
      final List<Candle> candles = CandleUtil.aggregateToCandles(forexDataBySymbol, state.timeFrame.inMinutes);
      emit(state.copyWith(candles: candles, forexData: forexDataBySymbol));
    } on DatabaseException catch (e) {
      emit(state.copyWith(errorMessage: e.userFriendlyErrorMessage));
    }
  }

  Future<void> _incrementPage(IncrementPageEvent event, Emitter<HistoryState> emit) async {
    emit(state.copyWith(currentPage: state.currentPage + 1));
  }

  Future<void> _decrementPage(DecrementPageEvent event, Emitter<HistoryState> emit) async {
    emit(state.copyWith(currentPage: state.currentPage - 1));
  }

  Future<void> _resetErrorMessage(ResetErrorMessageEvent event, Emitter<HistoryState> emit) async {
    emit(state.copyWith(errorMessage: ''));
  }
}