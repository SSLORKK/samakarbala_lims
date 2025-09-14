import 'package:get/get.dart';
import '../models/sample_model.dart';
import '../models/samples_store.dart';

class SamplesStoreController extends GetxController {
  final samples = <Sample>[].obs;

  @override
  void onInit() {
    super.onInit();
    // initialize from existing store
    samples.assignAll(SamplesStore().samples);
  }

  void addSample(Sample s) {
    samples.insert(0, s);
    // keep underlying store in sync
    SamplesStore().addSample(s);
  }

  void clear() {
    samples.clear();
    SamplesStore().clear();
  }
}
