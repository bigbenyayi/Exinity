import 'package:fxtm/features/forex/utils/base_socket_util.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketUtil extends BaseSocketUtil {
  @override
  WebSocketChannel createWebSocket(String url) {
    return WebSocketChannel.connect(Uri.parse(url));
  }
}