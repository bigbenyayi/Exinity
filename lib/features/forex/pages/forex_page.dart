import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fxtm/features/forex/blocs/forex_bloc/forex_bloc.dart';
import 'package:fxtm/features/forex/models/forex_rate/forex_rate.dart';
import 'package:fxtm/features/history/blocs/history_bloc/history_bloc.dart'
    hide IncrementPageEvent, DecrementPageEvent, ResetErrorMessageEvent;
import 'package:fxtm/features/history/pages/history_page.dart';
import 'package:fxtm/themes/app_theme.dart';
import 'package:fxtm/themes/models/app_theme_data/app_theme_data.dart';

part '../views/pagination_buttons.dart';
part '../views/forex_rate_item.dart';
part '../views/error_message_listener.dart';

class ForexPage extends StatefulWidget {
  const ForexPage({super.key});

  @override
  _ForexPageState createState() => _ForexPageState();
}

class _ForexPageState extends State<ForexPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 0) {
      setState(() {
        _selectedIndex = index;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This menu item is disabled')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppTheme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('FXTM Forex Tracker'),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: theme.color.background,
        unselectedItemColor: theme.color.neutral,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Markets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'News',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
      body: _ErrorMessageListener(
        child: BlocSelector<ForexBloc, ForexState, List<ForexRate>>(
          selector: (ForexState state) => state.currentForexRate,
          builder: (BuildContext context, List<ForexRate> currentForexRates) {
            if (currentForexRates.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: <Widget>[
                Expanded(
                  child: ListView.separated(
                    itemCount: currentForexRates.length,
                    separatorBuilder: (BuildContext context, int index) {
                      return Divider(height: 1, color: theme.color.neutral);
                    },
                    itemBuilder: (BuildContext context, int index) {
                      return _ForexRateItem(index: index);
                    },
                  ),
                ),
                const _PaginationButtons(),
              ],
            );
          },
        ),
      ),
    );
  }
}