import 'roof_material.dart';

/// Immutable record of a saved rainwater harvesting calculation.
class RainwaterCalculation {
  const RainwaterCalculation({
    required this.id,
    required this.label,
    required this.roofAreaSqM,
    required this.annualRainfallMm,
    required this.roofMaterial,
    required this.collectionEfficiency,
    required this.dailyDemandLiters,
    required this.estimatedAnnualLiters,
    required this.recommendedTankLiters,
    required this.createdAt,
  });

  final String id;
  final String label;
  final double roofAreaSqM;
  final double annualRainfallMm;
  final RoofMaterial roofMaterial;
  final double collectionEfficiency;
  final double dailyDemandLiters;
  final double estimatedAnnualLiters;
  final double recommendedTankLiters;
  final DateTime createdAt;
}
