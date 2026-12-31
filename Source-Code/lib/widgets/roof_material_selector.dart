import 'package:material_ui/material_ui.dart';

import '../models/roof_material.dart';

/// Selector widget for choosing a roof surface material.
class RoofMaterialSelector extends StatelessWidget {
  const RoofMaterialSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final RoofMaterial selected;
  final ValueChanged<RoofMaterial> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: RoofMaterial.values.map((material) {
        return ChoiceChip(
          label: Text(material.label),
          selected: material == selected,
          onSelected: (_) => onChanged(material),
        );
      }).toList(),
    );
  }
}
