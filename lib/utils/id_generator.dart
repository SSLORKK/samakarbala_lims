
class IdGenerator {
  static final IdGenerator _instance = IdGenerator._internal();
  factory IdGenerator() => _instance;
  IdGenerator._internal();

  static final Set<String> _usedSampleIds = {};
  static final Set<String> _reservedSampleIds = {};
  static int _lastSampleId = 0;
  static final Map<String, int> _lastUnitIds = {
    'SR': 0,  // Serology
    'MIC': 0, // Microbiology
    'P': 0,   // PCR
  };
  static final Set<String> _reservedUnitIds = {};

  // Reserve a sample ID for a user/unit (returns true if successful)
  bool reserveSampleId(String sampleId) {
    if (_usedSampleIds.contains(sampleId) || _reservedSampleIds.contains(sampleId)) {
      return false;
    }
    _reservedSampleIds.add(sampleId);
    return true;
  }

  // Release a reserved sample ID (if user cancels or times out)
  void releaseSampleId(String sampleId) {
    _reservedSampleIds.remove(sampleId);
  }

  String generateUniqueSampleId() {
    final year = DateTime.now().year.toString().substring(2); // Get last 2 digits of current year
    _lastSampleId++;
    var sampleNumber = _lastSampleId.toString().padLeft(6, '0');
    var newId = '$year-$sampleNumber';
    // Ensure uniqueness
    while (_usedSampleIds.contains(newId) || _reservedSampleIds.contains(newId)) {
      _lastSampleId++;
      sampleNumber = _lastSampleId.toString().padLeft(6, '0');
      newId = '$year-$sampleNumber';
    }
    _reservedSampleIds.add(newId);
    return newId;
  }

  // Preview next Sample ID without committing to state
  String previewNextSampleId() {
    final year = DateTime.now().year.toString().substring(2);
    var temp = _lastSampleId + 1;
    var candidate = '$year-${temp.toString().padLeft(6, '0')}';
    while (_usedSampleIds.contains(candidate) || _reservedSampleIds.contains(candidate)) {
      temp++;
      candidate = '$year-${temp.toString().padLeft(6, '0')}';
    }
    return candidate;
  }

  // Commit provided Sample ID (used when saving)
  void commitSampleId(String sampleId) {
    if (_usedSampleIds.contains(sampleId)) return;
    _usedSampleIds.add(sampleId);
    _reservedSampleIds.remove(sampleId);
    // Update last counter if this id is ahead
    final parts = sampleId.split('-');
    if (parts.length == 2) {
      final numPart = int.tryParse(parts[1]);
      if (numPart != null && numPart > _lastSampleId) {
        _lastSampleId = numPart;
      }
    }
  }

  // Reserve a unit ID for a user/unit (returns true if successful)
  bool reserveUnitId(String unitId) {
    if (_reservedUnitIds.contains(unitId)) {
      return false;
    }
    _reservedUnitIds.add(unitId);
    return true;
  }

  void releaseUnitId(String unitId) {
    _reservedUnitIds.remove(unitId);
  }

  String generateUnitId(String type) {
    if (!_lastUnitIds.containsKey(type)) {
      throw ArgumentError('Invalid unit type: $type');
    }
    _lastUnitIds[type] = _lastUnitIds[type]! + 1;
    var newId = '$type${_lastUnitIds[type]!.toString().padLeft(5, '0')}';
    while (_reservedUnitIds.contains(newId)) {
      _lastUnitIds[type] = _lastUnitIds[type]! + 1;
      newId = '$type${_lastUnitIds[type]!.toString().padLeft(5, '0')}';
    }
    _reservedUnitIds.add(newId);
    return newId;
  }

  // Preview next Unit ID without committing
  String previewNextUnitId(String type) {
    if (!_lastUnitIds.containsKey(type)) {
      throw ArgumentError('Invalid unit type: $type');
    }
    var temp = _lastUnitIds[type]! + 1;
    var candidate = '$type${temp.toString().padLeft(5, '0')}';
    while (_reservedUnitIds.contains(candidate)) {
      temp++;
      candidate = '$type${temp.toString().padLeft(5, '0')}';
    }
    return candidate;
  }

  // Commit a provided Unit ID
  void commitUnitId(String type, String unitId) {
    if (!_lastUnitIds.containsKey(type)) {
      throw ArgumentError('Invalid unit type: $type');
    }
    final numeric = int.tryParse(unitId.replaceFirst(type, ''));
    if (numeric != null && numeric > _lastUnitIds[type]!) {
      _lastUnitIds[type] = numeric;
    }
    _reservedUnitIds.remove(unitId);
  }

  // Helper method to check if a sample ID is already used or reserved
  bool isSampleIdUsed(String sampleId) {
    return _usedSampleIds.contains(sampleId) || _reservedSampleIds.contains(sampleId);
  }

}
