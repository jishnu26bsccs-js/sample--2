import '../models/roof_material.dart';

/// Pure Dart formulas for rainwater yield and tank sizing.
abstract final class CalculationEngine {
  static double estimateAnnualYieldLiters({
    required double roofAreaSqM,
    required double annualRainfallMm,
    required RoofMaterial roofMaterial,
    required double collectionEfficiency,
  }) {
    return roofAreaSqM * annualRainfallMm * roofMaterial.runoffCoefficient * collectionEfficiency;
  }

  static double recommendTankLiters({
    required double dailyDemandLiters,
    int reserveDays = 14,
  }) {
    return dailyDemandLiters * reserveDays;
  }
}
