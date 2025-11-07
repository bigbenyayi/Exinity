import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fxtm/features/forex/blocs/forex_bloc/forex_bloc.dart';
import 'package:fxtm/features/forex/models/forex_rate/forex_rate.dart';
import 'package:fxtm/features/forex/repositories/forex_repository.dart';
import 'package:fxtm/features/forex/utils/base_socket_util.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  dotenv.testLoad();

  late ForexBloc forexBloc;

  setUpAll(() async {
    initHydratedStorage();
  });

  setUp(() {
    final MockForexRepository mockRepository = MockForexRepository();
    forexBloc = ForexBloc(forexRepository: mockRepository, socketUtil: MockWebSocketUtil());
  });

  tearDownAll(() async {
    await HydratedBloc.storage.clear();
    await Hive.close();
  });

  test('Initial state is correct', () {
    expect(forexBloc.state.currentForexRate.length, 0);
  });

  test('Forex data is fetched properly', () async {
    await expectLater(
      forexBloc.stream,
      emits(isA<ForexState>()
          .having((ForexState state) => state.currentForexRate.length, 'rate count', 1)
          .having((ForexState state) => state.currentForexRate[0].symbol, 'first rate symbol', 'EUR/USD')),
    );
  });
}

class MockStorage extends Mock implements Storage {}

void initHydratedStorage() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final Storage hydratedStorage = MockStorage();
  when(() => hydratedStorage.write(any(), any<dynamic>())).thenAnswer((_) async {});
  HydratedBloc.storage = hydratedStorage;
}

class MockForexRepository extends Mock implements ForexRepository {
  @override
  Future<List<ForexRate>> fetchForexRates() async {
    return Future<List<ForexRate>>.value(<ForexRate>[
      const ForexRate(symbol: 'EUR/USD', currentPrice: 1.5165),
    ]);
  }
}

class MockWebSocketUtil extends Mock implements BaseSocketUtil {
  @override
  WebSocketChannel createWebSocket(String url) {
    return MockWebSocketChannel();
  }
}

class MockWebSocketChannel extends Mock implements WebSocketChannel {
  @override
  Stream<String> get stream => const Stream<String>.empty();

  @override
  WebSocketSink get sink => MockWebSocketSink();
}

class MockWebSocketSink extends Mock implements WebSocketSink {
  @override
  Future<void> close([int? closeCode, String? closeReason]) async {}
}