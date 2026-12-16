import 'package:flutter/foundation.dart';

import '../models/home_model.dart';
import '../services/home_service.dart';

class HomeController extends ChangeNotifier {
  HomeController({HomeService? service})
    : _state = (service ?? HomeService()).load();

  final HomeModel _state;

  HomeModel get state => _state;
}
