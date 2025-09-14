import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/ui.dart';
import '../widgets/disease_checkbox.dart';
import '../controllers/sample_form_controller.dart';

class SerologyScreen extends StatelessWidget {
  SerologyScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final SampleFormController ctl = Get.put(SampleFormController(departmentCode: 'SR'));

  String formatDate(DateTime dt) {
    final months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return "${dt.day}-${months[dt.month-1]}-${dt.year}";
  }
  // local state moved into controller; no instance fields required

  // Dropdown lists
  final List<String> companies = ["SAMA KARBALA", "BAWADI KARBALA", "SAMA ALREEF" , "SAHARAH KARBALA" , "ALRAYAN"];
  final List<String> farms =
      List.generate(60, (i) => "Farm ${(i + 1).toString().padLeft(2, '0')}");
  final List<String> cycles =
      List.generate(50, (i) => "Cycle ${(i + 1).toString().padLeft(2, '0')}");
  final List<String> houses =
      List.generate(16, (i) => "House ${(i + 1).toString().padLeft(2, '0')}");
  final List<String> flocks =
      List.generate(100, (i) => "Flock ${(i + 1).toString().padLeft(2, '0')}");

  final List<String> sampleTypes = ["Blood", "Swab", "Tissue", "Other"];
  final List<String> technicians = [
    "ANTONY",
    "BASSEM",
    "MUNTADER",
  ];

  final List<String> diseases = [
    "ND",
    "IBD",
    "IBD VP2"
    "IBV",
    "Reo",
    "EDS",
    "CAV",
    "ILT",
    "ILT-GB",
    "ILT-GI",
    "FLU-H5",
    "FLU-H9",
    "AEV",
    "FADV1",
    "FADV4",
    "SALM-D",
    "MS",
    "Mg",
    "aMPV",
  ];

  void saveForm(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      if (ctl.currentSampleId.value == '-' || ctl.currentUnitId.value == '-') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Generate Sample/Unit IDs before saving")),
        );
        return;
      }

      ctl.save();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Form Saved Successfully!")),
      );
    }
  }

  Widget buildDropdown({
    required String label,
    required List<String> items,
    String? selectedItem,
    Function(String?)? onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: selectedItem,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Serology Registration"),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ResponsiveTwoColumn(
                left: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionCard(
                      title: "Sample Information",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 0),
                          Row(
                            children: [
                              Expanded(child: Obx(() => Text("Sample ID: ${ctl.currentSampleId.value}"))),
                              IconButton(
                                tooltip: 'Preview IDs',
                                icon: const Icon(Icons.autorenew),
                                onPressed: () {
                                  ctl.previewIds();
                                },
                              ),
                            ],
                          ),
                          Obx(() => Text("Unit ID: ${ctl.currentUnitId.value}")),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: ctl.receivedDate.value ?? DateTime.now(),
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2100),
                              );
                              if (picked != null) {
                                ctl.receivedDate.value = picked;
                              }
                            },
                            child: AbsorbPointer(
                              child: Obx(() => TextFormField(
                                decoration: InputDecoration(
                                  labelText: "Date Received",
                                  suffixIcon: const Icon(Icons.calendar_today),
                                ),
                                controller: TextEditingController(
                                  text: ctl.receivedDate.value == null
                                    ? ''
                                    : formatDate(ctl.receivedDate.value!),
                                ),
                              )),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Age"),
                            keyboardType: TextInputType.number,
                            onChanged: (v) => ctl.age.value = v,
                          ),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "Company",
                            items: companies,
                            selectedItem: ctl.selectedCompany.value,
                            onChanged: (val) => ctl.selectedCompany.value = val,
                          )),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "Farm",
                            items: farms,
                            selectedItem: ctl.selectedFarm.value,
                            onChanged: (val) => ctl.selectedFarm.value = val,
                          )),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "Cycle",
                            items: cycles,
                            selectedItem: ctl.selectedCycle.value,
                            onChanged: (val) => ctl.selectedCycle.value = val,
                          )),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "House",
                            items: houses,
                            selectedItem: ctl.selectedHouse.value,
                            onChanged: (val) => ctl.selectedHouse.value = val,
                          )),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "Flock",
                            items: flocks,
                            selectedItem: ctl.selectedFlock.value,
                            onChanged: (val) => ctl.selectedFlock.value = val,
                          )),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "Sample Type",
                            items: sampleTypes,
                            selectedItem: ctl.selectedSampleType.value,
                            onChanged: (val) => ctl.selectedSampleType.value = val,
                          )),
                          const SizedBox(height: 16),
                          Obx(() => buildDropdown(
                            label: "Technician",
                            items: technicians,
                            selectedItem: ctl.technician.value.isEmpty ? null : ctl.technician.value,
                            onChanged: (val) => ctl.technician.value = val ?? '',
                          )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => saveForm(context),
                        icon: const Icon(Icons.save),
                        label: const Text("Save"),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                        ),
                      ),
                    ),
                  ],
                ),
                right: SectionCard(
                  title: "Diseases",
                  child: Obx(() => Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: diseases.map((disease) {
                      final isChecked = ctl.selectedDiseases.containsKey(disease);
                      final countValue = (ctl.selectedDiseases[disease] != null && ctl.selectedDiseases[disease]!.isNotEmpty)
                          ? int.tryParse(ctl.selectedDiseases[disease]!)
                          : null;
                      return DiseaseCheckbox(
                        disease: disease,
                        count: isChecked ? countValue : null,
                        onToggle: (checked) {
                          ctl.toggleDisease(disease);
                        },
                        onCountChanged: (val) {
                          ctl.setDiseaseCount(disease, val);
                        },
                      );
                    }).toList(),
                  )),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
