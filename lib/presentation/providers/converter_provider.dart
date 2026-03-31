import 'package:flutter/cupertino.dart';
import 'package:of21_unit_converter/data/models/unit_category_model.dart';
import 'package:of21_unit_converter/domain/entities/unit_category.dart';

import '../../core/app_strings.dart';

class ConverterProvider extends ChangeNotifier {

  final List<UnitCategory> _categories = UnitCategoryModel.categories;
  int _selectedCategoryIndex = 0;
  String _inputText = '';
  String _fromUnit = '';
  String _toUnit = '';

  List<UnitCategory> get categories => _categories;
  int get selectedCategoryIndex => _selectedCategoryIndex;
  String get inputText => _inputText;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;

  List<String> get _currentUnits => _categories[_selectedCategoryIndex].units;
  List<String> get currentUnits => _currentUnits;

  // Constructor of the ConverterProvider
  ConverterProvider(){
    _fromUnit = _currentUnits[0];
    _toUnit = _currentUnits[1];
  }

  String get result {

    final double? inputValue = double.tryParse(_inputText);

    if(inputValue == null) return AppStrings.resultHint;

    final double converted = UnitCategoryModel.convert(
      value: inputValue,
      fromUnit: _fromUnit,
      toUnit: _toUnit,
      categoryName: _categories[_selectedCategoryIndex].name,
    );

    return _format(converted);

  }

  String _format(double value){

    String formatted = value.toStringAsFixed(6);
    formatted = formatted.replaceAll(RegExp(r'\.?0*$'), '');
    return formatted;

  }

  void selectedCategory(int index){

    _selectedCategoryIndex = index;

    _fromUnit = _currentUnits[0];
    _toUnit = _currentUnits[1];
     _inputText = '';
     notifyListeners();

  }

  void updateInput(String value){

    _inputText = value;
    notifyListeners();

  }

  void updateFromUnit(String unit){

    _fromUnit = unit;
    notifyListeners();

  }

  void updateToUnit(String unit){

    _toUnit = unit;
    notifyListeners();

  }

  void swapUnits() {

    final String temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    notifyListeners();

  }


}