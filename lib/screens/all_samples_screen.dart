import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/samples_store_controller.dart';

class AllSamplesScreen extends StatelessWidget {
  const AllSamplesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SamplesStoreController store = Get.find();
    String query = '';

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search Sample, Unit, Company, Farm or Dept',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    ),
                    onChanged: (val) => query = val,
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () => query = '',
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    child: Text('Clear'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              final samples = store.samples.where((s) {
                if (query.isEmpty) return true;
                final q = query.toLowerCase();
                return s.sampleId.toLowerCase().contains(q) ||
                    s.unitId.toLowerCase().contains(q) ||
                    (s.company ?? '').toLowerCase().contains(q) ||
                    (s.farm ?? '').toLowerCase().contains(q) ||
                    s.department.toLowerCase().contains(q);
              }).toList();

              return samples.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.inbox_rounded, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 12),
                          Text('No samples yet', style: Theme.of(context).textTheme.bodyLarge),
                          const SizedBox(height: 8),
                          Text('Create records from the registration screens on the left.', style: TextStyle(color: Colors.grey.shade600)),
                        ],
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width - 220),
                          child: DataTable(
                            dataRowMinHeight: 44,
                            dataRowMaxHeight: 56,
                            headingRowHeight: 56,
                            columns: [
                              DataColumn(label: Text('Received', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Sample ID', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Unit ID', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Department', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Company', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Farm', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Flock', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Type', style: TextStyle(fontWeight: FontWeight.w600))),
                              DataColumn(label: Text('Technician', style: TextStyle(fontWeight: FontWeight.w600))),
                            ],
                            rows: samples.map((s) {
                              return DataRow(cells: [
                                DataCell(Text(_formatDate(s.receivedAt))),
                                DataCell(Text(s.sampleId, style: TextStyle(fontWeight: FontWeight.w600))),
                                DataCell(Text(s.unitId)),
                                DataCell(_chip(s.department)),
                                DataCell(Text(s.company ?? '-')),
                                DataCell(Text(s.farm ?? '-')),
                                DataCell(Text(s.flock ?? '-')),
                                DataCell(Text(s.sampleType ?? '-')),
                                DataCell(Text(s.technician ?? '-')),
                              ]);
                            }).toList(),
                          ),
                        ),
                      ),
                    );
            }),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    // final h = dt.hour.toString().padLeft(2, '0');
    // final mi = dt.minute.toString().padLeft(2, '0');
    return '$m-$d-$y';
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: const TextStyle(color: Colors.blue)),
    );
  }
}


