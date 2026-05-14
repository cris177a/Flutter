import '../models/models.dart';
import '../data/diseases_data.dart';

class ExpertSystemService {
  /// Sistema experto basado en reglas con pesos bayesianos simplificados
  DiagnosisResult analyze(List<String> selectedSymptomIds) {
    if (selectedSymptomIds.isEmpty) {
      return DiagnosisResult(
        diseases: [],
        selectedSymptoms: selectedSymptomIds,
        timestamp: DateTime.now(),
        overallRisk: RiskLevel.bajo,
        generalAdvice: 'No se seleccionaron síntomas para analizar.',
      );
    }

    final List<Disease> diseases = DiseasesData.allDiseases.map((d) => Disease(
      name: d.name,
      description: d.description,
      symptoms: d.symptoms,
      riskLevel: d.riskLevel,
      recommendation: d.recommendation,
      speciality: d.speciality,
      emoji: d.emoji,
    )).toList();

    // Calcular score de coincidencia para cada enfermedad
    for (final disease in diseases) {
      disease.matchScore = _calculateMatchScore(
        selectedSymptomIds,
        disease.symptoms,
      );
    }

    // Filtrar enfermedades con al menos 25% de coincidencia
    final matched = diseases
        .where((d) => d.matchScore >= 0.25)
        .toList()
      ..sort((a, b) => b.matchScore.compareTo(a.matchScore));

    // Tomar top 5 resultados
    final topResults = matched.take(5).toList();

    // Determinar riesgo general
    final overallRisk = _calculateOverallRisk(topResults, selectedSymptomIds);

    return DiagnosisResult(
      diseases: topResults,
      selectedSymptoms: selectedSymptomIds,
      timestamp: DateTime.now(),
      overallRisk: overallRisk,
      generalAdvice: _generateGeneralAdvice(overallRisk, selectedSymptomIds),
    );
  }

  double _calculateMatchScore(List<String> selectedSymptoms, List<String> diseaseSymptoms) {
    if (diseaseSymptoms.isEmpty) return 0.0;

    int matches = 0;
    // Síntomas de alta importancia (si coinciden, aumentan el peso)
    final criticalSymptoms = ['dolor_pecho', 'dificultad_respirar', 'convulsiones', 'perdida_conciencia'];

    for (final symptom in selectedSymptoms) {
      if (diseaseSymptoms.contains(symptom)) {
        matches++;
        // Bonus por síntomas críticos
        if (criticalSymptoms.contains(symptom)) {
          matches++;
        }
      }
    }

    // Score = coincidencias / total síntomas de la enfermedad
    final coverageScore = matches / diseaseSymptoms.length;
    // Penalizar si hay muy pocos síntomas seleccionados en proporción a la enfermedad
    final selectedRatio = selectedSymptoms.length / diseaseSymptoms.length;
    
    // Fórmula híbrida
    return (coverageScore * 0.7) + (selectedRatio.clamp(0.0, 1.0) * 0.3);
  }

  RiskLevel _calculateOverallRisk(List<Disease> topDiseases, List<String> symptoms) {
    // Síntomas de emergencia inmediata
    final emergencySymptoms = ['dolor_pecho', 'convulsiones', 'perdida_conciencia', 'dificultad_respirar'];
    final hasEmergency = symptoms.any((s) => emergencySymptoms.contains(s));
    
    if (hasEmergency) return RiskLevel.urgente;

    if (topDiseases.isEmpty) return RiskLevel.bajo;

    // El riesgo general es el mayor riesgo entre los diagnósticos más probables
    final riskLevels = topDiseases.take(2).map((d) => d.riskLevel).toList();
    
    if (riskLevels.contains(RiskLevel.urgente)) return RiskLevel.urgente;
    if (riskLevels.contains(RiskLevel.alto)) return RiskLevel.alto;
    if (riskLevels.contains(RiskLevel.moderado)) return RiskLevel.moderado;
    return RiskLevel.bajo;
  }

  String _generateGeneralAdvice(RiskLevel risk, List<String> symptoms) {
    switch (risk) {
      case RiskLevel.urgente:
        return '⚠️ Algunos de tus síntomas requieren atención médica URGENTE. Por favor busca ayuda médica de inmediato o llama al número de emergencias.';
      case RiskLevel.alto:
        return 'Tus síntomas sugieren una condición que necesita evaluación médica pronto. Consulta a un médico en las próximas horas.';
      case RiskLevel.moderado:
        return 'Te recomendamos consultar a un médico en los próximos días para una evaluación adecuada de tus síntomas.';
      case RiskLevel.bajo:
        return 'Tus síntomas parecen de bajo riesgo, pero si persisten o empeoran, consulta a un profesional de salud.';
    }
  }
}
