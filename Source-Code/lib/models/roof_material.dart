/// Supported roof surface types and their runoff coefficients.
enum RoofMaterial {
  metal('Metal', 0.90),
  tile('Tile / Clay', 0.80),
  concrete('Concrete', 0.75),
  asphaltShingle('Asphalt Shingle', 0.85),
  greenRoof('Green Roof', 0.40);

  const RoofMaterial(this.label, this.runoffCoefficient);

  final String label;
  final double runoffCoefficient;
}
