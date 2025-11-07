part of '../pages/history_page.dart';

class _ErrorMessageListener extends StatelessWidget {
  final Widget _child;

  const _ErrorMessageListener({
    Key? key,
    required Widget child,
  })  : _child = child,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<HistoryBloc, HistoryState>(
      listenWhen: (HistoryState prevState, HistoryState state) {
        return prevState.errorMessage != state.errorMessage && state.errorMessage.isNotEmpty;
      },
      listener: (BuildContext context, HistoryState state) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        context.read<HistoryBloc>().add(const ResetErrorMessageEvent());
      },
      child: _child,
    );
  }
}