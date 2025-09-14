import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/disease_checkbox.dart';
import '../widgets/ui.dart';
import '../controllers/sample_form_controller.dart';

class PCRScreen extends StatelessWidget {
  PCRScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final SampleFormController ctl = Get.put(SampleFormController(departmentCode: 'P'));

  String formatDate(DateTime dt) {
    final months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return "${dt.day}-${months[dt.month-1]}-${dt.year}";
  }

  List<String> diseases = [
    "MG", "MS", "MG-CONV.", "MS-CONV.", "MG-TS11", "MS-H", "AIV-A", "AIV-H9",
    "AIV-H5", "ND-PATHO", "IBV", "IBV-VAR02", "IBV-QX", "IBV-COV.", "IBV-D274",
    "IBV-MASS", "IBV4/91", "MPV", "ILT-CONV.", "ORT", "ORT-CONV.", "CORYZA",
    "IBD-SCREEN", "IBD-A3", "MAREK(MD&RESPIN)", "FADV1", "ALV", "REV", "ANV",
    "EDS", "CAV", "AEV", "REO", "ASTRO", "ROTA-V A&D", "SALMONELLA", "HVT",
    "HVT-DIVA1", "HVT(Vaxxitek IBD)", "MG(ELK)", "MS(ELK)"
  ];

    // Dropdown lists (copied from serology for consistency)
    final List<String> companies = ["SAMA KARBALA", "BAWADI KARBALA", "SAMA ALREEF" , "SAHARAH KARBALA" , "ALRAYAN"];
    final List<String> farms = List.generate(60, (i) => "Farm ${(i + 1).toString().padLeft(2, '0')}");
    final List<String> cycles = List.generate(50, (i) => "Cycle ${(i + 1).toString().padLeft(2, '0')}");
    final List<String> houses = List.generate(16, (i) => "House ${(i + 1).toString().padLeft(2, '0')}");
    final List<String> flocks = List.generate(100, (i) => "Flock ${(i + 1).toString().padLeft(2, '0')}");
    final List<String> sampleTypes = ["Blood", "Swab", "Tissue", "Other"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("PCR Registration"),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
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
                                  Expanded(child: Obx(() => Text('Sample ID: ${ctl.currentSampleId.value}'))),
                                  IconButton(
                                    tooltip: 'Preview IDs',
                                    icon: const Icon(Icons.autorenew),
                                    onPressed: () {
                                      ctl.previewIds();
                                    },
                                  ),
                                ],
                              ),
                              Obx(() => Text('Unit ID: ${ctl.currentUnitId.value}')),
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
                                      labelText: "Received Date",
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
                              // reorder: Received Date, Company, Farm, Cycle, Flock, Source, House, Age, Sample Type
                              // Received Date already above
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
                                label: "Flock",
                                items: flocks,
                                selectedItem: ctl.selectedFlock.value,
                                onChanged: (val) => ctl.selectedFlock.value = val,
                              )),
                              const SizedBox(height: 16),
                              TextFormField(decoration: const InputDecoration(labelText: "Source")),
                              const SizedBox(height: 16),
                              Obx(() => buildDropdown(
                                label: "House",
                                items: houses,
                                selectedItem: ctl.selectedHouse.value,
                                onChanged: (val) => ctl.selectedHouse.value = val,
                              )),
                              const SizedBox(height: 16),
                              TextFormField(
                                decoration: const InputDecoration(labelText: "Age"),
                                keyboardType: TextInputType.number,
                                onChanged: (v) => ctl.age.value = v,
                              ),
                              const SizedBox(height: 16),
                              Obx(() => buildDropdown(
                                label: "Sample Type",
                                items: sampleTypes,
                                selectedItem: ctl.selectedSampleType.value,
                                onChanged: (val) => ctl.selectedSampleType.value = val,
                              )),
                              const SizedBox(height: 16),
                              Obx(() => TextFormField(
                                initialValue: ctl.technician.value.isEmpty ? null : ctl.technician.value,
                                decoration: const InputDecoration(labelText: "Technician Name"),
                                onChanged: (v) => ctl.technician.value = v,
                              )),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),
                        SectionCard(
                          title: "PCR Details",
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // moved after Sample Type
                              Obx(() => TextFormField(
                                initialValue: ctl.extraction.value.isEmpty ? null : ctl.extraction.value,
                                decoration: const InputDecoration(labelText: "Extraction"),
                                keyboardType: TextInputType.number,
                                onChanged: (v) => ctl.extraction.value = v,
                              )),
                              const SizedBox(height: 16),
                              Obx(() => TextFormField(
                                initialValue: ctl.detection.value.isEmpty ? null : ctl.detection.value,
                                decoration: const InputDecoration(labelText: "Detection"),
                                keyboardType: TextInputType.number,
                                onChanged: (v) => ctl.detection.value = v,
                              )),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (ctl.currentSampleId.value == '-' || ctl.currentUnitId.value == '-') {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Generate Sample/Unit IDs before saving')),
                                  );
                                  return;
                                }
                                ctl.save();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('PCR sample saved')),
                                );
                              }
                            },
                            child: const Text("Save"),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 1,
                    child: SectionCard(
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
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
}
