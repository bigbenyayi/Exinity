part of '../pages/history_page.dart';

class _PaginationButtons extends StatelessWidget {
  const _PaginationButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppTheme.of(context);
    return BlocBuilder<HistoryBloc, HistoryState>(
      buildWhen: (HistoryState prevState, HistoryState state) {
        return prevState.currentPage != state.currentPage || prevState.totalPages != state.totalPages;
      },
      builder: (BuildContext context, HistoryState state) {
        if (state.totalPages <= 1) {
          return const SizedBox();
        }
        return Row(
          children: <Widget>[
            Expanded(
              child: Visibility(
                visible: state.currentPage < state.totalPages - 1,
                child: IconButton(
                  icon: Icon(Icons.chevron_left, color: theme.color.neutral),
                  onPressed: () {
                    context.read<HistoryBloc>().add(const IncrementPageEvent());
                  },
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            Expanded(
              child: Visibility(
                visible: state.currentPage >= 1,
                child: IconButton(
                  icon: Icon(Icons.chevron_right, color: theme.color.neutral),
                  onPressed: () {
                    context.read<HistoryBloc>().add(const DecrementPageEvent());
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
