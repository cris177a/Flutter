import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF1C1C1E);
  static const Color surfaceLight = Color(0xFF2C2C2E);
  static const Color card = Color(0xFF1C1C1E);
  
  static const Color primary = Color(0xFF0A84FF);
  static const Color primaryLight = Color(0xFF409CFF);
  static const Color secondary = Color(0xFF30D158);
  static const Color accent = Color(0xFFFF9F0A);
  
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E8E93);
  static const Color textTertiary = Color(0xFF636366);
  
  // Risk colors
  static const Color riskBajo = Color(0xFF30D158);
  static const Color riskModerado = Color(0xFFFF9F0A);
  static const Color riskAlto = Color(0xFFFF453A);
  static const Color riskUrgente = Color(0xFFFF2D55);
  
  static Color getRiskColor(String risk) {
    switch (risk.toLowerCase()) {
      case 'bajo': return riskBajo;
      case 'moderado': return riskModerado;
      case 'alto': return riskAlto;
      case 'urgente': return riskUrgente;
      default: return riskBajo;
    }
  }
}

class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A84FF), Color(0xFF0040DD)],
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0D0D0D), Color(0xFF000000)],
  );
  
  static LinearGradient riskGradient(String risk) {
    switch (risk.toLowerCase()) {
      case 'bajo': return const LinearGradient(colors: [Color(0xFF1A3A25), Color(0xFF0D1F14)]);
      case 'moderado': return const LinearGradient(colors: [Color(0xFF3A2A0D), Color(0xFF1F1506)]);
      case 'alto': return const LinearGradient(colors: [Color(0xFF3A1510), Color(0xFF1F0A07)]);
      case 'urgente': return const LinearGradient(colors: [Color(0xFF3A0D17), Color(0xFF1F060C)]);
      default: return const LinearGradient(colors: [Color(0xFF1A3A25), Color(0xFF0D1F14)]);
    }
  }
}
