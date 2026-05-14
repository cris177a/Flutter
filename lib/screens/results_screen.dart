import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../widgets/app_colors.dart';
import '../data/symptoms_data.dart';
import 'disease_detail_screen.dart';

class ResultsScreen extends StatefulWidget {
  final DiagnosisResult result;
  const ResultsScreen({super.key, required this.result});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _itemAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    final count = widget.result.diseases.length + 2;
    _itemAnimations = List.generate(count, (i) {
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            (i * 0.12).clamp(0.0, 0.8),
            ((i * 0.12) + 0.3).clamp(0.0, 1.0),
            curve: Curves.easeOut,
          ),
        ),
      );
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _riskLabel {
    switch (widget.result.overallRisk) {
      case RiskLevel.bajo: return 'Bajo';
      case RiskLevel.moderado: return 'Moderado';
      case RiskLevel.alto: return 'Alto';
      case RiskLevel.urgente: return 'URGENTE';
    }
  }

  Color get _riskColor {
    switch (widget.result.overallRisk) {
      case RiskLevel.bajo: return AppColors.riskBajo;
      case RiskLevel.moderado: return AppColors.riskModerado;
      case RiskLevel.alto: return AppColors.riskAlto;
      case RiskLevel.urgente: return AppColors.riskUrgente;
    }
  }

  String get _riskEmoji {
    switch (widget.result.overallRisk) {
      case RiskLevel.bajo: return '✅';
      case RiskLevel.moderado: return '⚠️';
      case RiskLevel.alto: return '🔴';
      case RiskLevel.urgente: return '🚨';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Resultados del Análisis',
          style: GoogleFonts.dmSans(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Risk banner
          _buildAnimated(0, _buildRiskBanner()),
          const SizedBox(height: 16),

          // General advice
          _buildAnimated(1, _buildAdviceCard()),
          const SizedBox(height: 20),

          // Selected symptoms
          _buildAnimated(1, _buildSelectedSymptoms()),
          const SizedBox(height: 20),

          // Results title
          if (widget.result.diseases.isNotEmpty) ...[
            _buildAnimated(1, Text(
              'Posibles condiciones',
              style: GoogleFonts.dmSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            )),
            const SizedBox(height: 6),
            _buildAnimated(1, Text(
              'Ordenadas por mayor coincidencia con tus síntomas',
              style: GoogleFonts.dmSans(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            )),
            const SizedBox(height: 14),
            ...List.generate(
              widget.result.diseases.length,
              (i) => _buildAnimated(i + 2, _buildDiseaseCard(widget.result.diseases[i], i)),
            ),
          ] else
            _buildAnimated(1, _buildNoResults()),

          const SizedBox(height: 20),
          _buildAnimated(widget.result.diseases.length + 2, _buildDisclaimer()),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildAnimated(int index, Widget child) {
    final anim = index < _itemAnimations.length ? _itemAnimations[index] : _itemAnimations.last;
    return AnimatedBuilder(
      animation: anim,
      builder: (_, __) => Opacity(
        opacity: anim.value,
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - anim.value)),
          child: child,
        ),
      ),
    );
  }

  Widget _buildRiskBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_riskColor.withOpacity(0.3), _riskColor.withOpacity(0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _riskColor.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Text(_riskEmoji, style: const TextStyle(fontSize: 36)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nivel de Riesgo',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    color: _riskColor.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  _riskLabel,
                  style: GoogleFonts.dmSans(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: _riskColor,
                  ),
                ),
              ],
            ),
          ),
          // Risk indicator dots
          Column(
            children: RiskLevel.values.map((r) {
              final isActive = r.index <= widget.result.overallRisk.index;
              return Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.symmetric(vertical: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? _riskColor : _riskColor.withOpacity(0.2),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAdviceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('💡', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.result.generalAdvice,
              style: GoogleFonts.dmSans(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedSymptoms() {
    final symptoms = widget.result.selectedSymptoms
        .map((id) => SymptomsData.allSymptoms.where((s) => s.id == id).firstOrNull)
        .where((s) => s != null)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Síntomas analizados (${symptoms.length})',
          style: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: symptoms.map((s) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.surfaceLight),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(s!.emoji, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 6),
                Text(
                  s.name,
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildDiseaseCard(Disease disease, int index) {
    final riskLabel = _getRiskLabel(disease.riskLevel);
    final riskColor = AppColors.getRiskColor(riskLabel.toLowerCase());
    final score = (disease.matchScore * 100).clamp(0, 100).round();

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DiseaseDetailScreen(disease: disease)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: index == 0
              ? Border.all(color: AppColors.primary.withOpacity(0.4), width: 1.5)
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(disease.emoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (index == 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '#1',
                                style: GoogleFonts.dmSans(
                                  fontSize: 10,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          Expanded(
                            child: Text(
                              disease.name,
                              style: GoogleFonts.dmSans(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        disease.speciality,
                        style: GoogleFonts.dmSans(
                          fontSize: 11,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 18),
              ],
            ),
            const SizedBox(height: 14),

            // Match score bar
            Row(
              children: [
                Text(
                  'Coincidencia',
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    color: AppColors.textTertiary,
                  ),
                ),
                const Spacer(),
                Text(
                  '$score%',
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: disease.matchScore.clamp(0.0, 1.0),
                backgroundColor: AppColors.surfaceLight,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                minHeight: 5,
              ),
            ),
            const SizedBox(height: 12),

            // Risk badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: riskColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Riesgo $riskLabel',
                style: GoogleFonts.dmSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: riskColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getRiskLabel(RiskLevel level) {
    switch (level) {
      case RiskLevel.bajo: return 'Bajo';
      case RiskLevel.moderado: return 'Moderado';
      case RiskLevel.alto: return 'Alto';
      case RiskLevel.urgente: return 'Urgente';
    }
  }

  Widget _buildNoResults() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('🔍', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 16),
          Text(
            'Sin coincidencias claras',
            style: GoogleFonts.dmSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Los síntomas seleccionados no coinciden suficientemente con enfermedades en nuestra base de datos. Te recomendamos consultar a un médico.',
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.surfaceLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '⚠️ Aviso importante',
            style: GoogleFonts.dmSans(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Esta aplicación tiene fines informativos y preventivos únicamente. Los resultados NO constituyen un diagnóstico médico. Siempre consulta a un profesional de la salud para un diagnóstico y tratamiento adecuado.',
            style: GoogleFonts.dmSans(
              fontSize: 12,
              color: AppColors.textTertiary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
