/// 게임에 참여한 한 사람과 그 사람이 모두 흡수하는 데 걸린 시간.
class Participant {
  final String name;
  final Duration time;
  final bool isMe;

  const Participant({
    required this.name,
    required this.time,
    this.isMe = false,
  });
}

/// 등수가 매겨진 한 줄.
class RankedEntry {
  final int rank;
  final Participant participant;

  const RankedEntry({required this.rank, required this.participant});
}

/// 순위 화면 전체 상태: 1등부터 마지막 등수까지의 줄.
class RankingModel {
  final List<RankedEntry> entries;

  const RankingModel({this.entries = const []});
}
