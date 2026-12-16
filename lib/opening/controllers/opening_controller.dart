import 'package:flutter/foundation.dart';

import '../models/opening_model.dart';
import '../services/opening_service.dart';

class OpeningController extends ChangeNotifier {
  OpeningController({OpeningService? service})
    : _state = (service ?? OpeningService()).load();

  final OpeningModel _state;

  OpeningModel get state => _state;
}
