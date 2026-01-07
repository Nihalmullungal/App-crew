import 'package:app_crew/presentation/common/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CommonWidgets {
  static Widget customTextField({
    required TextEditingController controller,
    required String hint,
    bool isPassword = false,
    int? maxLines = 1,
    void Function(String)? onChanged,
    String? Function(String?)? validator,
    Widget? suffix,
    bool isBorderNeeded = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TextFormField(
        controller: controller,
        validator: validator,
        maxLines: maxLines,

        onChanged: onChanged,
        obscureText: isPassword,
        decoration: InputDecoration(
          suffixIcon: suffix,
          hintText: hint,
          fillColor: Colors.white,
          filled: true,
          border: isBorderNeeded
              ? OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                )
              : InputBorder.none,
        ),
      ),
    );
  }

  static Widget customButton({
    required VoidCallback onPressed,
    required Widget hint,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20),
          ),
        ),
        child: hint,
      ),
    );
  }

  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  static ScaffoldFeatureController getSnackbar({
    required BuildContext ctx,
    required String msg,
    required bool isSuccess,
  }) {
    return ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(msg),

        backgroundColor: isSuccess ? Colors.green : Colors.red,
      ),
    );
  }
}
