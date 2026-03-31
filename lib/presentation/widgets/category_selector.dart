import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/converter_provider.dart';

class CategorySelector extends StatelessWidget{

  const CategorySelector({super.key, required this.onTap});

  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context){

    final converterProvider = context.watch<ConverterProvider>();

    return Row(
      spacing: 10,
      mainAxisAlignment: .center,
      crossAxisAlignment: .center,
      children: List.generate(
        converterProvider.categories.length,
        (int index) {

          final category = converterProvider.categories[index];
          final isSelected = index == converterProvider.selectedCategoryIndex;

          return  GestureDetector(
            onTap: (){
              // converterProvider.selectedCategory(index);
              onTap(index);
            },
            child: Container(
              width: 116,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isSelected ? Theme.of(context).primaryColor.withAlpha(80) :
                  Theme.of(context).colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(16)
              ),
              child: Column(
                children: [
                  Icon(category.iconData,
                    color: isSelected ? Theme.of(context).primaryColor : null,
                  ),
                  const SizedBox(height: 10),
                  FittedBox(
                      child: Text(
                        category.name,
                        softWrap: false,
                        style: TextStyle(
                          color: isSelected ? Theme.of(context).primaryColor : null,
                        ),
                      )
                  )
                ],
              ),
            ),
          );

          }

      )
    );

  }

}