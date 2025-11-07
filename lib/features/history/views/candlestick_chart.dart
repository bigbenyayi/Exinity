part of '../pages/history_page.dart';

class _CandlestickChart extends StatelessWidget {
  const _CandlestickChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppTheme.of(context);
    final double screenWidth = MediaQuery.of(context).size.width;

    final double barWidth = screenWidth / 90;

    return BlocSelector<HistoryBloc, HistoryState, List<Candle>>(
      selector: (HistoryState state) => state.currentCandles,
      builder: (BuildContext context, List<Candle> candles) {
        if (candles.isEmpty) {
          return const SizedBox();
        }
        final HistoryState state = context.read<HistoryBloc>().state;
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: BarChart(
            BarChartData(
              barGroups: _createCandlestickBars(candles, barWidth),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 50,
                    getTitlesWidget: (double value, TitleMeta meta) {
                      if (value == state.highestHigh || value == state.lowestLow) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: FittedBox(
                            child: Text(
                              value.toStringAsFixed(4),
                              style: TextStyle(fontSize: 1, color: theme.color.neutral),
                            ),
                          ),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
                topTitles: const AxisTitles(),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 20,
                    interval: (candles.length / 5).ceilToDouble(),
                    getTitlesWidget: (double value, TitleMeta meta) {
                      final int index = value.toInt();
                      return (candles.length > 20 && index % 4 != 0)
                          ? Container()
                          : Text(
                        '${candles[index].openTime.hour}:${candles[index].openTime.minute < 10 ? '0' : ''}${candles[index].openTime.minute}',
                        style: TextStyle(fontSize: 10, color: theme.color.neutral),
                      );
                    },
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              gridData: const FlGridData(),
            ),
          ),
        );
      },
    );
  }

  List<BarChartGroupData> _createCandlestickBars(List<Candle> candles, double barWidth) {
    return candles.asMap().entries.map((MapEntry<int, Candle> entry) {
      final Candle candle = entry.value;
      final Color color = candle.hasIncreased ? Colors.green : Colors.red;
      return BarChartGroupData(
        x:  entry.key,
        barRods: <BarChartRodData>[
          BarChartRodData(
            toY: candle.high,
            fromY: candle.low,
            color: Colors.grey,
            width: barWidth / 4,
          ),
          BarChartRodData(
            toY: candle.hasIncreased ? candle.close : candle.open,
            fromY: candle.hasIncreased ? candle.open : candle.close,
            color: color,
            width: barWidth,
          ),
        ],
      );
    }).toList();
  }
}
