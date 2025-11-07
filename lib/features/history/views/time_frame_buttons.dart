part of '../pages/history_page.dart';

class _TimeFrameButtons extends StatelessWidget {
  const _TimeFrameButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppTheme.of(context);
    return BlocSelector<HistoryBloc, HistoryState, TimeFrame>(
      selector: (HistoryState state) {
        return state.timeFrame;
      },
      builder: (BuildContext context, TimeFrame timeFrame) {
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 16.0,
          runSpacing: 16.0,
          children: <OutlinedButton>[
            for (final TimeFrame timeFrame in TimeFrame.values) ...<OutlinedButton>[
              OutlinedButton(
                onPressed: () {
                  context.read<HistoryBloc>().add(ChangeTimeFrameEvent(timeFrame: timeFrame));
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: timeFrame == timeFrame ? theme.color.primary : theme.color.neutral,
                  ),
                  backgroundColor:
                  timeFrame == timeFrame ? theme.color.primary.withAlpha(50) : Colors.transparent,
                ),
                child: Text(
                  timeFrame.label,
                  style: TextStyle(
                    color: timeFrame == timeFrame ? Colors.white : theme.color.neutral,
                  ),
                ),
              ),
            ]
          ],
        );
      },
    );
  }
}
