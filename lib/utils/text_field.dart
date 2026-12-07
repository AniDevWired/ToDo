import 'package:material_ui/material_ui.dart';
import 'package:todo/utils/colors.dart';

class MyCustomTextField extends StatelessWidget {
  final bool obscureText;
  final String hintText;
  final TextEditingController controller;
  final bool enableSuggestions;
  final FocusNode? focusNode;
  final void Function(String)? onChange;
  final bool readOnly;
  final String? text;
  final String? errorText;
  const MyCustomTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    required this.controller,
    required this.enableSuggestions,
    this.focusNode,
    this.onChange,
    this.text,
    required this.readOnly, 
    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: TextFormField(
        style: TextStyle(
          color: onPrimary,
          fontSize: 16,
          fontFamily: "Geist_Pixel",
        ),
        controller: controller,
        focusNode: focusNode,
        enableInteractiveSelection: false,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: onSurface),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: onPrimary),
            borderRadius: BorderRadius.circular(10),
          ),
          fillColor: secondary,
          filled: true,
          hintText: hintText,
          hintFadeDuration: Duration(milliseconds: 700),
          hintStyle: TextStyle(color: onSurface),
          labelText: text,
          alignLabelWithHint: true,
          errorText: errorText,
          errorStyle: TextStyle(color: error),
        ),
        obscureText: obscureText,
        enableSuggestions: enableSuggestions,
        textAlign: TextAlign.center,
        cursorColor: tertiary,
        //maxLines: 10,
        //textInputAction: TextInputAction.newline,
        //keyboardType: TextInputType.multiline,
        onChanged: onChange,
        readOnly: readOnly,
      ),
    );
  }
}
