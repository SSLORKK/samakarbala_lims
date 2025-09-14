import 'package:get/get.dart';
// ...no direct Flutter imports needed here
import '../utils/id_generator.dart';
import '../models/sample_model.dart';
import '../models/samples_store.dart';
import 'samples_store_controller.dart';

class SampleFormController extends GetxController {
  final String departmentCode; // e.g. 'SR', 'P', 'MIC'
  final IdGenerator _idGenerator = IdGenerator();

  SampleFormController({required this.departmentCode});

  final currentSampleId = '-'.obs;
  final currentUnitId = '-'.obs;
  final receivedDate = Rxn<DateTime>();

  final selectedCompany = RxnString();
  final selectedFarm = RxnString();
  final selectedCycle = RxnString();
  final selectedHouse = RxnString();
  final selectedFlock = RxnString();
  final selectedSampleType = RxnString();
  final technician = ''.obs;

  final extraction = ''.obs;
  final detection = ''.obs;
  final age = ''.obs;

  // disease name -> count (nullable string)
  final selectedDiseases = <String, String?>{}.obs;

  void previewIds() {
    currentSampleId.value = _idGenerator.previewNextSampleId();
    currentUnitId.value = _idGenerator.previewNextUnitId(departmentCode);
  }

  void toggleDisease(String disease) {
    if (selectedDiseases.containsKey(disease)) {
      selectedDiseases.remove(disease);
    } else {
      selectedDiseases[disease] = '1';
    }
  }

  void setDiseaseCount(String disease, String val) {
    selectedDiseases[disease] = val;
  }

  void clear() {
    currentSampleId.value = '-';
    currentUnitId.value = '-';
    receivedDate.value = null;
    selectedCompany.value = null;
    selectedFarm.value = null;
    selectedCycle.value = null;
    selectedHouse.value = null;
    selectedFlock.value = null;
    selectedSampleType.value = null;
    technician.value = '';
    extraction.value = '';
    detection.value = '';
    selectedDiseases.clear();
  }

  void save() {
    if (currentSampleId.value == '-' || currentUnitId.value == '-') {
      return;
    }

    final finalized = {
      for (final entry in selectedDiseases.entries)
        entry.key: int.tryParse(entry.value ?? '') ?? 0
    };

    final sample = Sample(
      sampleId: currentSampleId.value,
      unitId: currentUnitId.value,
      receivedAt: receivedDate.value ?? DateTime.now(),
      department: departmentCode,
      testsOrDiseases: finalized,
      company: selectedCompany.value,
      farm: selectedFarm.value,
      cycle: selectedCycle.value,
      house: selectedHouse.value,
      flock: selectedFlock.value,
      sampleType: selectedSampleType.value,
      technician: technician.value.isEmpty ? null : technician.value,
    );

    SamplesStore().addSample(sample);
    // Also update any reactive store controllers via Get.find if present
    try {
      final store = Get.find<SamplesStoreController>();
      store.addSample(sample);
    } catch (_) {}

    clear();
  }
}

