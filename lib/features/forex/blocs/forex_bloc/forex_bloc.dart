import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fxtm/common/extensions/database_exception_extension.dart';
import 'package:fxtm/common/extensions/dio_exception_type_extension.dart';
import 'package:fxtm/features/forex/enums/socket_event_type.dart';
import 'package:fxtm/features/forex/models/forex_rate/forex_rate.dart';
import 'package:fxtm/features/forex/repositories/forex_repository.dart';
import 'package:fxtm/features/forex/utils/base_socket_util.dart';
import 'package:fxtm/features/history/models/forex_data/forex_data.dart';
import 'package:fxtm/features/history/utils/sqflite_util.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

part 'forex_bloc.freezed.dart';
part 'forex_bloc.g.dart';
part 'forex_event.dart';
part 'forex_state.dart';

class ForexBloc extends HydratedBloc<ForexEvent, ForexState> {
  final ForexRepository _forexRepository;
  final BaseSocketUtil _socketUtil;
  WebSocketChannel? _channel;

  ForexBloc({required ForexRepository forexRepository, required BaseSocketUtil socketUtil})
      : _forexRepository = forexRepository,
        _socketUtil = socketUtil,
        super(const ForexState()) {
    on<_LoadForexEvent>(_loadForex);
    on<_StreamForexPricesEvent>(_streamForexPrices);
    on<_HandlePriceUpdateEvent>(_handlePriceUpdate);
    on<IncrementPageEvent>(_incrementPage);
    on<DecrementPageEvent>(_decrementPage);
    on<ResetErrorMessageEvent>(_resetErrorMessage);
    add(const _LoadForexEvent());
  }

  Future<void> _loadForex(_LoadForexEvent event, Emitter<ForexState> emit) async {
    try {
      List<ForexRate> rates = await _forexRepository.fetchForexRates();
      rates = rates.map((ForexRate fr) {
        final int index = state.forexRates.indexWhere((ForexRate efr) => efr.symbol == fr.symbol);
        if (index == -1) {
          return fr;
        }
        final ForexRate rate = state.forexRates[index];
        return fr.copyWith(
          percentChange: rate.percentChange,
          change: rate.percentChange,
          currentPrice: rate.currentPrice,
        );
      }).toList();
      emit(state.copyWith(forexRates: rates));
      add(const _StreamForexPricesEvent());
    } on DioException catch (e) {
      emit(state.copyWith(errorMessage: e.type.userFriendlyErrorMessage));
    }
  }

  Future<void> _handlePriceUpdate(_HandlePriceUpdateEvent event, Emitter<ForexState> emit) async {
    final List<ForexRate> rates = <ForexRate>[...state.forexRates];
    try {
      ForexDatabaseHelper().insertMultiple(event._data);
    } on DatabaseException catch (e) {
      emit(state.copyWith(errorMessage: e.userFriendlyErrorMessage));
    }
    for (final ForexData forex in event._data) {
      final int index = rates.indexWhere((ForexRate fr) => fr.webSocketSymbol == forex.symbol);
      final double change = rates[index].currentPrice == 0
          ? 0
          : forex.price - rates[index].currentPrice;
      final double percentChange = rates[index].currentPrice == 0
          ? 0
          : ((forex.price - rates[index].currentPrice) / rates[index].currentPrice) * 100;
      rates[index] = rates[index].copyWith(
        currentPrice: forex.price,
        change: change,
        percentChange: percentChange,
      );
    }
    emit(state.copyWith(forexRates: rates));
  }

  Future<void> _streamForexPrices(_StreamForexPricesEvent event, Emitter<ForexState> emit) async {
    await _channel?.sink.close();
    _channel = _socketUtil.createWebSocket('wss://ws.finnhub.io?token=${dotenv.env['API_KEY']}')
      ..stream.listen((dynamic message) {
          final dynamic data = json.decode(message);
          if (SocketEventType.fromData(data['type']) == SocketEventType.trade) {
            final List<ForexData> forexPrices =
                List<ForexData>.from(data['data'].map((dynamic x) => ForexData.fromJson(x)));
            add(_HandlePriceUpdateEvent(data: forexPrices));
          }
        },
        onError: (dynamic error) {
          if (error is WebSocketChannelException) {
            emit(state.copyWith(errorMessage: 'Connection failed. Please check your internet connection.'));
          } else if (error.toString().contains('timeout')) {
            emit(state.copyWith(errorMessage: 'Connection timed out. Please try again later.'));
          } else {
            emit(state.copyWith(errorMessage: 'An unknown connection error occurred.'));
          }
        },
      );
    for (final ForexRate rate in state.currentForexRate) {
      _channel!.sink.add(jsonEncode(rate.websocketSubscriptionPayload));
    }
  }

  Future<void> _incrementPage(IncrementPageEvent event, Emitter<ForexState> emit) async {
    add(const _StreamForexPricesEvent());
    emit(state.copyWith(currentPage: state.currentPage + 1));
  }

  Future<void> _decrementPage(DecrementPageEvent event, Emitter<ForexState> emit) async {
    add(const _StreamForexPricesEvent());
    emit(state.copyWith(currentPage: state.currentPage - 1));
  }

  Future<void> _resetErrorMessage(ResetErrorMessageEvent event, Emitter<ForexState> emit) async {
    emit(state.copyWith(errorMessage: ''));
  }

  @override
  Future<void> close() async {
    await _channel?.sink.close();
    super.close();
  }

  @override
  ForexState? fromJson(Map<String, dynamic> json) {
    return ForexState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(ForexState state) {
    return state.toJson();
  }
}