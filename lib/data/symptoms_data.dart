import '../models/models.dart';

class SymptomsData {
  static const List<Symptom> allSymptoms = [
    // Cabeza y neurológicos
    Symptom(id: 'dolor_cabeza', name: 'Dolor de cabeza', emoji: '🤕', category: 'Cabeza'),
    Symptom(id: 'mareo', name: 'Mareo', emoji: '😵', category: 'Cabeza'),
    Symptom(id: 'confusion', name: 'Confusión mental', emoji: '🌀', category: 'Cabeza'),
    Symptom(id: 'vision_borrosa', name: 'Visión borrosa', emoji: '👁️', category: 'Cabeza'),
    Symptom(id: 'convulsiones', name: 'Convulsiones', emoji: '⚡', category: 'Cabeza'),
    Symptom(id: 'perdida_conciencia', name: 'Pérdida de conciencia', emoji: '😴', category: 'Cabeza'),

    // Respiratorio
    Symptom(id: 'tos', name: 'Tos', emoji: '😮‍💨', category: 'Respiratorio'),
    Symptom(id: 'congestion', name: 'Congestión nasal', emoji: '🤧', category: 'Respiratorio'),
    Symptom(id: 'dificultad_respirar', name: 'Dificultad para respirar', emoji: '😮', category: 'Respiratorio'),
    Symptom(id: 'dolor_garganta', name: 'Dolor de garganta', emoji: '😣', category: 'Respiratorio'),
    Symptom(id: 'silbido_pecho', name: 'Silbido en el pecho', emoji: '🔊', category: 'Respiratorio'),
    Symptom(id: 'flema', name: 'Flema / mucosidad', emoji: '💧', category: 'Respiratorio'),

    // Fiebre y sistémico
    Symptom(id: 'fiebre', name: 'Fiebre', emoji: '🌡️', category: 'General'),
    Symptom(id: 'escalofrios', name: 'Escalofríos', emoji: '🥶', category: 'General'),
    Symptom(id: 'fatiga', name: 'Fatiga / cansancio', emoji: '😩', category: 'General'),
    Symptom(id: 'sudoracion', name: 'Sudoración excesiva', emoji: '💦', category: 'General'),
    Symptom(id: 'perdida_peso', name: 'Pérdida de peso', emoji: '⚖️', category: 'General'),
    Symptom(id: 'falta_apetito', name: 'Falta de apetito', emoji: '🍽️', category: 'General'),

    // Digestivo
    Symptom(id: 'nausea', name: 'Náusea', emoji: '🤢', category: 'Digestivo'),
    Symptom(id: 'vomito', name: 'Vómito', emoji: '🤮', category: 'Digestivo'),
    Symptom(id: 'diarrea', name: 'Diarrea', emoji: '🚽', category: 'Digestivo'),
    Symptom(id: 'dolor_abdominal', name: 'Dolor abdominal', emoji: '🫀', category: 'Digestivo'),
    Symptom(id: 'estreñimiento', name: 'Estreñimiento', emoji: '😖', category: 'Digestivo'),
    Symptom(id: 'acidez', name: 'Acidez / reflujo', emoji: '🔥', category: 'Digestivo'),

    // Piel
    Symptom(id: 'erupcion', name: 'Erupción cutánea', emoji: '🔴', category: 'Piel'),
    Symptom(id: 'picazon', name: 'Picazón', emoji: '🖐️', category: 'Piel'),
    Symptom(id: 'amarillamiento', name: 'Piel amarillenta', emoji: '🟡', category: 'Piel'),
    Symptom(id: 'palidez', name: 'Palidez', emoji: '😐', category: 'Piel'),

    // Musculoesquelético
    Symptom(id: 'dolor_muscular', name: 'Dolor muscular', emoji: '💪', category: 'Músculo'),
    Symptom(id: 'dolor_articular', name: 'Dolor en articulaciones', emoji: '🦴', category: 'Músculo'),
    Symptom(id: 'rigidez', name: 'Rigidez', emoji: '🧊', category: 'Músculo'),

    // Cardiovascular
    Symptom(id: 'palpitaciones', name: 'Palpitaciones', emoji: '❤️', category: 'Corazón'),
    Symptom(id: 'dolor_pecho', name: 'Dolor en el pecho', emoji: '💔', category: 'Corazón'),
    Symptom(id: 'presion_alta', name: 'Presión alta', emoji: '📈', category: 'Corazón'),

    // Urinario
    Symptom(id: 'ardor_orinar', name: 'Ardor al orinar', emoji: '🔥', category: 'Urinario'),
    Symptom(id: 'frecuencia_urinaria', name: 'Frecuencia urinaria', emoji: '🚽', category: 'Urinario'),
    Symptom(id: 'orina_oscura', name: 'Orina oscura', emoji: '🌑', category: 'Urinario'),
  ];

  static List<Symptom> getByCategory(String category) {
    return allSymptoms.where((s) => s.category == category).toList();
  }

  static List<String> get categories {
    return allSymptoms.map((s) => s.category).toSet().toList();
  }
}
