import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../models/stage_model.dart';
import '../services/stage_service.dart';

class StageController extends ChangeNotifier {
  StageController({this.itemCount = 12, this.seed = 7, StageService? service})
    : _service = service ?? StageService();

  final StageService _service;
  final int itemCount;
  final int seed;

  StageModel? _state;
  Size _area = Size.zero;
  bool _finished = false;

  /// 놀이 공간 크기가 정해지기 전에는 null.
  StageModel? get state => _state;
  bool get isFinished => _finished;

  /// 놀이 공간 크기가 정해지면 한 번만 판을 깐다.
  void setUp(Size area) {
    _area = area;
    _state ??= _service.newGame(area, count: itemCount, seed: seed);
  }

  /// 시계가 갈 때마다 부른다.
  void tick(Duration elapsed) {
    if (_state == null || _finished) return;
    _state = _state!.copyWith(elapsed: elapsed);
    notifyListeners();
  }

  /// 손가락이 움직인 만큼 구멍을 옮긴다. 이번 움직임으로 게임이 끝났으면 true.
  bool drag(Offset delta) {
    if (_state == null || _finished) return false;
    _state = _service.moveHole(_state!, delta, _area);
    if (_state!.isCleared) _finished = true;
    notifyListeners();
    return _finished;
  }
}
