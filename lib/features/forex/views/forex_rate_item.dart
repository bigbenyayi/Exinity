part of '../pages/forex_page.dart';

class _ForexRateItem extends StatelessWidget {
  final int _index;

  const _ForexRateItem({required int index}) : _index = index;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppTheme.of(context);
    final ForexRate rate = context.read<ForexBloc>().state.currentForexRate[_index];
    final IconData arrowIcon = rate.hasIncreased ? Icons.arrow_drop_up : Icons.arrow_drop_down;
    final Color arrowColor = rate.hasIncreased ? Colors.green : Colors.red;
    return ListTile(
      tileColor: _index.isOdd ? theme.color.background : Colors.white.withAlpha((255 * .1).toInt()),
      leading: Visibility(
        visible: rate.isChangeRelevant,
        child: Icon(arrowIcon, color: arrowColor),
      ),
      title: Text(
        rate.symbol,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xffb4b4b4)),
      ),
      subtitle: Text(
        'Price: ${rate.currentPrice.toStringAsFixed(4)}',
        style: TextStyle(color: Colors.grey[600], fontSize: 14),
      ),
      trailing: rate.isChangeRelevant ? Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Text(
            '${rate.hasIncreased ? '+' : ''}${rate.change.toStringAsFixed(4)}',
            style: TextStyle(
              color: arrowColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            '${rate.percentChange >= 0 ? '+' : ''}${rate.percentChange.toStringAsFixed(2)}%',
            style: TextStyle(
              color: arrowColor,
              fontSize: 12,
            ),
          ),
        ],
      ) : null,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) {
              return BlocProvider<HistoryBloc>(
                create: (BuildContext context) => HistoryBloc(forexRate: rate),
                child: const HistoryPage(),
              );
            },
          ),
        );
      },
    );
  }
}