/// 순위 계산. 화면과 떼어 두어 테스트하기 쉽게 한다.
library;

/// 게임에 참여한 한 사람과 그 사람이 모두 흡수하는 데 걸린 시간.
class Participant {
  const Participant({
    required this.name,
    required this.time,
    this.isMe = false,
  });

  final String name;
  final Duration time;
  final bool isMe;
}

/// 등수가 매겨진 한 줄.
class RankedEntry {
  const RankedEntry({required this.rank, required this.participant});

  final int rank;
  final Participant participant;
}

/// 지금은 기기 한 대라 내 기록과 함께 보여 줄 예시 참가자.
/// 나중에 여러 명이 접속하면 이 목록 대신 서버에서 받은 기록을 넣는다.
const List<Participant> exampleParticipants = [
  Participant(name: '별똥별', time: Duration(milliseconds: 18400)),
  Participant(name: '달토끼', time: Duration(milliseconds: 25100)),
  Participant(name: '은하수', time: Duration(milliseconds: 31700)),
  Participant(name: '혜성', time: Duration(milliseconds: 42000)),
];

/// 빨리 끝낸 사람부터(시간 오름차순) 1등, 2등… 을 매긴다.
/// 기록이 같으면 같은 등수를 주고, 다음 등수는 그만큼 건너뛴다(1, 1, 3).
List<RankedEntry> rankParticipants(List<Participant> participants) {
  final sorted = [...participants]..sort((a, b) => a.time.compareTo(b.time));
  final result = <RankedEntry>[];
  for (var i = 0; i < sorted.length; i++) {
    final sameAsBefore = i > 0 && sorted[i].time == sorted[i - 1].time;
    final rank = sameAsBefore ? result[i - 1].rank : i + 1;
    result.add(RankedEntry(rank: rank, participant: sorted[i]));
  }
  return result;
}

/// 12.3초 처럼 소수 한 자리 초로 바꾼다.
String formatSeconds(Duration time) =>
    '${(time.inMilliseconds / 1000).toStringAsFixed(1)}초';
