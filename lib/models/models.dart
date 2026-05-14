enum RiskLevel { bajo, moderado, alto, urgente }

class Symptom {
  final String id;
  final String name;
  final String emoji;
  final String category;

  const Symptom({
    required this.id,
    required this.name,
    required this.emoji,
    required this.category,
  });
}

class Disease {
  final String name;
  final String description;
  final List<String> symptoms;
  final RiskLevel riskLevel;
  final String recommendation;
  final String speciality;
  final String emoji;
  double matchScore;

  Disease({
    required this.name,
    required this.description,
    required this.symptoms,
    required this.riskLevel,
    required this.recommendation,
    required this.speciality,
    required this.emoji,
    this.matchScore = 0.0,
  });
}

class DiagnosisResult {
  final List<Disease> diseases;
  final List<String> selectedSymptoms;
  final DateTime timestamp;
  final RiskLevel overallRisk;
  final String generalAdvice;

  DiagnosisResult({
    required this.diseases,
    required this.selectedSymptoms,
    required this.timestamp,
    required this.overallRisk,
    required this.generalAdvice,
  });
}
