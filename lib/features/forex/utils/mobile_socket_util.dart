import 'package:fxtm/features/forex/utils/base_socket_util.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class MobileSocketUtil extends BaseSocketUtil {
  @override
  WebSocketChannel createWebSocket(String url) {
    return IOWebSocketChannel.connect(url);
  }
}