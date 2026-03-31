import 'package:flutter/material.dart';

class UnitDropdown extends StatelessWidget{

  const UnitDropdown({
    super.key,
    required this.label,
    required this.selectedUnits,
    required this.units,
    required this.onChanged
  });

  final String label;
  final String selectedUnits;
  final List<String> units;
  final ValueChanged<String?> onChanged;


  @override
  Widget build(BuildContext context){

    return DropdownButtonFormField<String>(

      initialValue: selectedUnits,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
      items: units.map((unit) => DropdownMenuItem(
        value: unit,
        child: Text(unit, overflow: TextOverflow.ellipsis),
      )).toList(),
      onChanged: onChanged,

    );

  }


}