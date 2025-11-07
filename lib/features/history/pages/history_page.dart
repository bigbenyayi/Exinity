import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fxtm/features/history/blocs/history_bloc/history_bloc.dart';
import 'package:fxtm/features/history/enums/time_frame.dart';
import 'package:fxtm/features/history/models/candle/candle.dart';
import 'package:fxtm/themes/app_theme.dart';
import 'package:fxtm/themes/models/app_theme_data/app_theme_data.dart';

part '../views/candlestick_chart.dart';
part '../views/pagination_buttons.dart';
part '../views/time_frame_buttons.dart';
part '../views/error_message_listener.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${context.read<HistoryBloc>().state.forexRate.symbol} History'),
      ),
      body: SingleChildScrollView(
        child: _ErrorMessageListener(
          child: BlocBuilder<HistoryBloc, HistoryState>(
            buildWhen: (HistoryState prevState, HistoryState state) {
              return prevState.timeFrame != state.timeFrame;
            },
            builder: (BuildContext context, HistoryState state) {
              return const Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  _TimeFrameButtons(),
                  AspectRatio(
                    aspectRatio: kIsWeb ? 2 : 1,
                    child: Column(
                      children: <Widget>[
                        Expanded(child: _CandlestickChart()),
                        _PaginationButtons(),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}