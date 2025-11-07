enum SocketEventType {
  ping,
  trade;

  static SocketEventType fromData(String data) {
    return values.firstWhere((SocketEventType set)=> set.name == data);
  }
}