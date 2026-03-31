import 'package:flutter/material.dart';
import 'package:of21_unit_converter/core/app_strings.dart';
import 'package:of21_unit_converter/presentation/providers/converter_provider.dart';
import 'package:of21_unit_converter/presentation/widgets/category_selector.dart';
import 'package:of21_unit_converter/presentation/widgets/input_field.dart';
import 'package:of21_unit_converter/presentation/widgets/result_card.dart';
import 'package:of21_unit_converter/presentation/widgets/unit_dropdown.dart';
import 'package:provider/provider.dart';

class ConverterScreen extends StatefulWidget{

  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {

  late final TextEditingController controller;

  @override
  void initState(){
    super.initState();
    controller = TextEditingController(
        text: context.read<ConverterProvider>().inputText
    );
  }

  @override
  void dispose(){
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){

    final convertedProvider = context.watch<ConverterProvider>();

    return Scaffold(

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),
              Container(
                alignment: Alignment.center,
                width: double.infinity,
                height: 70,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withAlpha(80),
                ),
                child: Text(AppStrings.appTitle, style: TextStyle(color: Theme.of(context).primaryColor, fontSize: 24, fontWeight: .w500),),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20,
                  children: [

                    Text(AppStrings.chooseCategory,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    CategorySelector(
                      onTap: (int index){
                        context.read<ConverterProvider>().selectedCategory(index);
                        controller.clear();
                        convertedProvider.updateInput('');
                      },
                    ),
                    Text(AppStrings.enterValue,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    InputField(
                      controller: controller,
                    ),
                    Text(AppStrings.selectUnits,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      spacing: 10,
                      children: [
                        Expanded(
                          child: UnitDropdown(
                            label: AppStrings.fromLabel,
                            selectedUnits: convertedProvider.fromUnit,
                            units: convertedProvider.currentUnits,
                            onChanged: (String? value){
                              convertedProvider.updateFromUnit(value!);
                            },
                          ),
                        ),
                        InkWell(
                          onTap: context.read<ConverterProvider>().swapUnits,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor.withAlpha(80),
                              borderRadius: BorderRadius.circular(6)
                            ),
                            child: Icon(Icons.swap_horiz),
                          ),
                        ),
                        Expanded(
                          child: UnitDropdown(
                            label: AppStrings.toLabel,
                            selectedUnits: convertedProvider.toUnit,
                            units: convertedProvider.currentUnits,
                            onChanged: (String? value){
                              convertedProvider.updateToUnit(value!);
                            },
                          ),
                        )
                      ],
                    ),
                    ResultCard()
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

    );

  }
}