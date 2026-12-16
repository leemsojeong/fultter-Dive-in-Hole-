/// 채팅 화면에 보여 줄 글자. 메시지 목록은 채팅을 만들 때 여기에 더한다.
class ChatModel {
  final String title;
  final String emptyMessage;

  const ChatModel({this.title = '채팅', this.emptyMessage = '아직 준비 중이에요'});
}
