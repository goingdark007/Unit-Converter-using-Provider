import 'package:flutter/material.dart';
import 'package:of21_unit_converter/domain/entities/unit_category.dart';

class UnitCategoryModel extends UnitCategory {

  const UnitCategoryModel({
    required super.name,
    required super.iconData,
    required super.units,
  });

  static const List<UnitCategoryModel> categories = [
    UnitCategoryModel(
      name: 'Length',
      iconData: Icons.straighten,
      units: ['Meter', 'Kilometer', 'Mile', 'Foot', 'Inch', 'Centimeter'],
    ),

    UnitCategoryModel(
      name: 'Weight',
      iconData: Icons.fitness_center,
      units: ['Kilogram', 'Gram', 'Pound', 'Ounce'],
    ),
    UnitCategoryModel(
      name: 'Temperature',
      iconData: Icons.thermostat,
      units: ['Celsius', 'Fahrenheit', 'Kelvin'],
    ),
  ];

  static double convert({
    required double value,
    required String fromUnit,
    required String toUnit,
    required String categoryName
  }) {

    if(fromUnit == toUnit) return value;


    switch(categoryName){

      case 'Length':
        return convertLength(value, fromUnit, toUnit);
      case 'Weight':
        return convertWeight(value, fromUnit, toUnit);
      case 'Temperature':
        return convertTemperature(value, fromUnit, toUnit);
      default:
        return 0.0;
    }

  }

  static double convertLength(double value, String fromUnit, String toUnit) {

    final double inMeters = _toMeters(value, fromUnit);
    return _fromMeters(inMeters, toUnit);

  }

  static double _fromMeters(double value, String unit){

    switch(unit){

      case 'Meter':
        return value;
      case 'Kilometer':
        return value / 1000;
      case 'Mile':
        return value / 1609.34;
      case 'Foot':
        return value / 3.28084;
      case 'Inch':
        return value / 39.3701;
      case 'Centimeter':
        return value / 100;
      default:
        return value;

    }

  }

  static double _toMeters(double value, String unit){

    switch(unit){

      case 'Meter':
        return value;
      case 'Kilometer':
        return value * 1000;
      case 'Mile':
        return value * 1609.34;
      case 'Foot':
        return value * 0.3048; // 1 Foot = 0.3048 Meters
      case 'Inch':
        return value * 0.0254; // 1 Inch = 0.0254 Meters
      case 'Centimeter':
        return value * 0.01;
      default:
        return value;
    }

  }
  
  /// Weight
  static double convertWeight(double value, String fromUnit, String toUnit) {

    double kg;

    switch(fromUnit){

      case 'Kilogram':
        kg = value;
        break;
      case 'Gram':
        kg = value / 1000;
        break;
      case 'Pound':
        kg = value / 2.20462;
        break;
      case 'Ounce':
        kg = value / 35.274;
        break;
      default:
        kg = value;
        break;

    }

    switch(toUnit){

      case 'Kilogram':
        return kg;
      case 'Gram':
        return kg * 1000;
      case 'Pound':
        return kg * 2.20462;
      case 'Ounce':
        return kg * 35.274;
      default:
        return kg;

    }

  }

  /// Temperature
  static double convertTemperature(double value, String fromUnit, String toUnit) {

    double celsius;

    switch(fromUnit){

      case 'Celsius':
        celsius = value;
        break;
      case 'Fahrenheit':
        celsius = (value - 32) * 5/9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
        break;

    }

    switch(toUnit){

      case 'Celsius':
        return celsius;
      case 'Fahrenheit':
        return (celsius * 9/5) + 32;
      case 'Kelvin':
        return celsius + 273.15;
      default:
        return celsius;

    }

  }

}
