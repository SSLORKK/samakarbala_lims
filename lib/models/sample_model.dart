class Sample {
  final String sampleId;
  final String unitId;
  final DateTime receivedAt;
  final String? company;
  final String? farm;
  final String? cycle;
  final String? house;
  final String? flock;
  final String? sampleType;
  final String? technician;
  final String department; // e.g., SR, P, MIC
  final Map<String, int> testsOrDiseases; // name -> number of samples

  Sample({
    required this.sampleId,
    required this.unitId,
    required this.receivedAt,
    required this.department,
    required this.testsOrDiseases,
    this.company,
    this.farm,
    this.cycle,
    this.house,
    this.flock,
    this.sampleType,
    this.technician,
  });

  Sample copyWith({
    String? sampleId,
    String? unitId,
    DateTime? receivedAt,
    String? company,
    String? farm,
    String? cycle,
    String? house,
    String? flock,
    String? sampleType,
    String? technician,
    String? department,
    Map<String, int>? testsOrDiseases,
  }) {
    return Sample(
      sampleId: sampleId ?? this.sampleId,
      unitId: unitId ?? this.unitId,
      receivedAt: receivedAt ?? this.receivedAt,
      company: company ?? this.company,
      farm: farm ?? this.farm,
      cycle: cycle ?? this.cycle,
      house: house ?? this.house,
      flock: flock ?? this.flock,
      sampleType: sampleType ?? this.sampleType,
      technician: technician ?? this.technician,
      department: department ?? this.department,
      testsOrDiseases: testsOrDiseases ?? this.testsOrDiseases,
    );
  }
}


