import 'package:flutter/foundation.dart';
import 'sample_model.dart';

class SamplesStore extends ChangeNotifier {
  static final SamplesStore _instance = SamplesStore._internal();
  factory SamplesStore() => _instance;
  SamplesStore._internal();

  final List<Sample> _samples = [];

  List<Sample> get samples => List.unmodifiable(_samples);

  void addSample(Sample sample) {
    _samples.insert(0, sample);
    notifyListeners();
  }

  void clear() {
    _samples.clear();
    notifyListeners();
  }
}


