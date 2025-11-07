import 'package:dio/dio.dart';
import 'package:fxtm/features/forex/models/forex_rate/forex_rate.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'forex_client.g.dart';

@RestApi(baseUrl: 'https://finnhub.io/api/v1')
abstract class ForexClient {
  factory ForexClient(Dio dio, {ParseErrorLogger errorLogger}) = _ForexClient;

  @GET('/forex/symbol')
  Future<List<ForexRate>> getForexRates(@Query('exchange') String exchange);
}
