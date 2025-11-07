part of '../pages/forex_page.dart';

class _PaginationButtons extends StatelessWidget {
  const _PaginationButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppTheme.of(context);
    return BlocBuilder<ForexBloc, ForexState>(
      buildWhen: (ForexState prevState, ForexState state) {
        return prevState.currentPage != state.currentPage;
      },
      builder: (BuildContext context, ForexState state) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          color: theme.color.background,
          child: Row(
            children: <Widget>[
              Expanded(
                child: Visibility(
                  visible: state.currentPage > 1,
                  child: IconButton(
                    icon: Icon(Icons.chevron_left, color: theme.color.neutral),
                    onPressed: () {
                      context.read<ForexBloc>().add(const DecrementPageEvent());
                    },
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  '${state.currentPage} / ${state.totalPages}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.color.neutral,
                    fontSize: 18,
                  ),
                ),
              ),
              Expanded(
                child: Visibility(
                  visible: state.currentPage < state.totalPages,
                  child: IconButton(
                    icon: Icon(Icons.chevron_right, color: theme.color.neutral),
                    onPressed: () {
                      context.read<ForexBloc>().add(const IncrementPageEvent());
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
