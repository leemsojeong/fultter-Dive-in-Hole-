import 'package:flutter/foundation.dart';

import '../models/ranking_model.dart';
import '../services/ranking_service.dart';

class RankingController extends ChangeNotifier {
  /// [myTime]은 방금 끝낸 내 기록(없으면 다른 참가자만), [others]는 함께 겨룬 사람들.
  RankingController({
    Duration? myTime,
    List<Participant> others = exampleParticipants,
    RankingService? service,
  }) : _state = RankingModel(
         entries: (service ?? RankingService()).rank([
           ...others,
           if (myTime != null) Participant(name: '나', time: myTime, isMe: true),
         ]),
       );

  final RankingModel _state;

  RankingModel get state => _state;
}
