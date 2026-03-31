import 'package:flutter/material.dart';
import 'package:of21_unit_converter/presentation/providers/converter_provider.dart';
import 'package:provider/provider.dart';

import '../../core/app_strings.dart';

class ResultCard extends StatelessWidget{

  const ResultCard({super.key});

  @override
  Widget build(BuildContext context){

    final converterProvider = context.watch<ConverterProvider>();

    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      height: 210,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withAlpha(80),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            AppStrings.resultLabel,
            style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 24, fontWeight: .w600),
          ),
          SizedBox(
            width: 260,
            child: Text(
              converterProvider.result,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 32, fontWeight: .w600),
            ),
          ),
          const SizedBox(height: 10),
          Text('${converterProvider.fromUnit}   --->    ${converterProvider.toUnit}',
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).primaryColor,
            ),
          )
        ],
      ),
    );

  }


}