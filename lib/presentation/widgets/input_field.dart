import 'package:flutter/material.dart';
import 'package:of21_unit_converter/core/app_strings.dart';
import 'package:provider/provider.dart';

import '../providers/converter_provider.dart';

class InputField extends StatefulWidget{

  const InputField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {



  @override
  Widget build(BuildContext context){

    return TextField(
      controller: widget.controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: AppStrings.inputLabel,
        hintText: AppStrings.inputHint,
        prefixIcon: const Icon(Icons.edit_note),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon: widget.controller.text.isNotEmpty
          ? IconButton(
          icon: const Icon(Icons.clear),
          onPressed: (){
            widget.controller.clear();
            context.read<ConverterProvider>().updateInput('');
            setState(() {});
          },
        ) : null,
      ),
      onChanged: (value){
        context.read<ConverterProvider>().updateInput(value);
      },

    );

  }
}