part of '../pages/forex_page.dart';

class _ErrorMessageListener extends StatelessWidget {
  final Widget _child;

  const _ErrorMessageListener({
    Key? key,
    required Widget child,
  })  : _child = child,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForexBloc, ForexState>(
      listenWhen: (ForexState prevState, ForexState state) {
        return prevState.errorMessage != state.errorMessage && state.errorMessage.isNotEmpty;
      },
      listener: (BuildContext context, ForexState state) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        context.read<ForexBloc>().add(const ResetErrorMessageEvent());
      },
      child: _child,
    );
  }
}