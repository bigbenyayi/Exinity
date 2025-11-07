import 'package:fxtm/features/forex/clients/forex_client/forex_client.dart';
import 'package:fxtm/features/forex/models/forex_rate/forex_rate.dart';

class ForexRepository {
  static const String _OANDA = 'oanda';

  final ForexClient _client;

  const ForexRepository({
    required ForexClient forexClient,
  }) : _client = forexClient;


  Future<List<ForexRate>> fetchForexRates() async {
    return await _client.getForexRates(_OANDA);
  }
}