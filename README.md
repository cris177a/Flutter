# 🩺 MedAI — Sistema Experto de Diagnóstico

Aplicación móvil desarrollada en **Flutter** que utiliza un sistema experto con inteligencia artificial para analizar síntomas y generar posibles enfermedades relacionadas.

## ✨ Características

- **Sistema Experto con IA** — Motor de inferencia bayesiano que analiza síntomas y genera diagnósticos
- **40+ Síntomas** — Categorizados en: Cabeza, Respiratorio, Digestivo, Cardiovascular, Piel, etc.
- **20+ Enfermedades** — Base de conocimiento completa con niveles de riesgo
- **4 Niveles de Riesgo** — Bajo ✅ / Moderado ⚠️ / Alto 🔴 / Urgente 🚨
- **Recomendaciones médicas** — Consejos específicos por condición y especialidad
- **Diseño iOS-style Dark** — UI moderna y bonita con animaciones fluidas
- **100% offline** — No requiere internet ni servidor externo

## 📱 Pantallas

1. **Splash Screen** — Animación de inicio con pulso
2. **Home** — Dashboard principal con estadísticas y consejos
3. **Selección de Síntomas** — Grid interactivo con búsqueda y filtros por categoría
4. **Resultados** — Diagnósticos ordenados por coincidencia con barras de progreso
5. **Detalle de Enfermedad** — Información completa, síntomas y recomendaciones
6. **Historial** — Panel de diagnósticos anteriores
7. **Info** — Explicación del algoritmo y limitaciones

## 🧠 Algoritmo del Sistema Experto

```
Score = (Cobertura de síntomas × 0.7) + (Proporción de síntomas seleccionados × 0.3)
```

- Síntomas críticos (dolor en pecho, dificultad respirar, convulsiones) tienen peso extra
- Filtra enfermedades con >25% de coincidencia
- Muestra top 5 resultados ordenados por score
- Determina riesgo general automáticamente

## 🚀 Instalación

### Requisitos
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code con extensión Flutter
- Dispositivo o emulador Android/iOS

### Pasos

```bash
# 1. Clonar o descomprimir el proyecto
cd medai_diagnostico

# 2. Instalar dependencias
flutter pub get

# 3. Ejecutar en dispositivo
flutter run

# 4. Build APK (Android)
flutter build apk --release

# 5. Build para iOS
flutter build ios --release
```

## 📦 Dependencias principales

| Paquete | Uso |
|---------|-----|
| `google_fonts` | Fuente DM Sans |
| `flutter_animate` | Animaciones |
| `percent_indicator` | Barras de progreso |
| `animated_text_kit` | Texto animado |

## ⚠️ Aviso Legal

Esta aplicación tiene fines **informativos y preventivos únicamente**. Los resultados NO constituyen un diagnóstico médico profesional. Siempre consulta a un médico certificado para diagnóstico y tratamiento.

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                    # Entry point
├── models/
│   └── models.dart              # Modelos de datos
├── data/
│   ├── symptoms_data.dart       # Base de datos de síntomas
│   └── diseases_data.dart       # Base de datos de enfermedades
├── services/
│   └── expert_system_service.dart  # Motor de inferencia
├── screens/
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   ├── symptoms_screen.dart
│   ├── results_screen.dart
│   ├── disease_detail_screen.dart
│   ├── history_screen.dart
│   └── info_screen.dart
└── widgets/
    └── app_colors.dart          # Paleta de colores y gradientes
```
