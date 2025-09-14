import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/disease_checkbox.dart';
import '../controllers/sample_form_controller.dart';

class MicrobiologyScreen extends StatelessWidget {
  MicrobiologyScreen({super.key});
  final _formKey = GlobalKey<FormState>();
  final SampleFormController ctl = Get.put(SampleFormController(departmentCode: 'MIC'));

  String formatDate(DateTime dt) {
    final months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return "${dt.day}-${months[dt.month-1]}-${dt.year}";
  }

  final List<String> tests = [
    "CULTURE", "FUNGI", "SALMONELLA",
    "TOTAL BACTERIL COUNT (TBC)", "TOTAL FUNGI COUNT", "WORKER SAMPLE (SALMONELLA)",
    "WATER", "FEED-CULTURE", "FEED-SALMONELLA",
    "FEED-TOTAL BACTERIL COUNT (TBC)", "FEED-TOTAL FUNGI COUNT"
  ];

  void _saveForm(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    if (ctl.currentSampleId.value == '-' || ctl.currentUnitId.value == '-') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Generate Sample/Unit IDs before saving')),
      );
      return;
    }

    ctl.save();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Microbiology sample saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
      appBar: AppBar(
        title: const Text("Microbiology Registration"),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sample Info
                  Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 20),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Sample Information",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          // IDs section with manual generator
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 0),
                                    Obx(() => Text('Sample ID: ${ctl.currentSampleId.value}')),
                                    const SizedBox(height: 8),
                                    Obx(() => Text('Unit ID: ${ctl.currentUnitId.value}')),
                                    const SizedBox(height: 16),
                                    // ...existing code...
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Preview IDs',
                                icon: const Icon(Icons.autorenew),
                                onPressed: () {
                                  ctl.previewIds();
                                },
                              )
                            ],
                          ),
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
                          TextFormField(decoration: const InputDecoration(labelText: "Company")),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "Farm")),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "Flock")),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "Source")),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "House")),
                          const SizedBox(height: 16),
                          TextFormField(
                            decoration: const InputDecoration(labelText: "Age"),
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "Sample Type")),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "Technetion Name")),
                          const SizedBox(height: 16),
                          Obx(() => TextFormField(
                            decoration: const InputDecoration(labelText: "Number of Samples"),
                            keyboardType: TextInputType.number,
                            initialValue: ctl.selectedDiseases["NO. OF SAMPLES"],
                            onChanged: (val) {
                              ctl.setDiseaseCount("NO. OF SAMPLES", val);
                            },
                          )),
                          const SizedBox(height: 16),
                          TextFormField(decoration: const InputDecoration(labelText: "Cycle")),
                        ],
                      ),
                    ),
                  ),

                  // Tests selection
                  Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 20),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Tests",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          Obx(() => Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: tests.map((test) {
                              final isChecked = ctl.selectedDiseases.containsKey(test);
                              final countValue = (ctl.selectedDiseases[test] != null && ctl.selectedDiseases[test]!.isNotEmpty)
                                  ? int.tryParse(ctl.selectedDiseases[test]!)
                                  : null;
                              return DiseaseCheckbox(
                                disease: test,
                                count: isChecked ? countValue : null,
                                onToggle: (checked) {
                                  ctl.toggleDisease(test);
                                },
                                onCountChanged: (val) {
                                  ctl.setDiseaseCount(test, val);
                                },
                                // Show full test name
                                key: ValueKey(test),
                              );
                            }).toList(),
                          )),
                        ],
                      ),
                    ),
                  ),

                  // Save
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _saveForm(context),
                      child: const Text("Save"),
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
}
