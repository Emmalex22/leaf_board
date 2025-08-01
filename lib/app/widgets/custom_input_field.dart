import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InputField extends StatelessWidget {
  final String label;
  final String hintText;
  final bool isPassword;
  final IconData? prefixIcon;
  final RxBool isPasswordHidden;
  final VoidCallback togglePasswordIcon;
  final TextEditingController controller;

  const InputField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.prefixIcon,
    required this.isPasswordHidden,
    required this.togglePasswordIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        // Only wrap with Obx if this is a password field
        isPassword
            ? Obx(() {
                final hide = isPasswordHidden.value;
                return TextField(
                  controller: controller,
                  obscureText: hide,
                  decoration: InputDecoration(
                    hintText: hintText,
                    prefixIcon:
                        prefixIcon != null ? Icon(prefixIcon) : null,
                    suffixIcon: IconButton(
                      icon: Icon(
                          hide ? Icons.visibility_off : Icons.visibility),
                      onPressed: togglePasswordIcon,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          color: Colors.green, width: 1.0),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              })
            : TextField(
                controller: controller,
                obscureText: false,
                decoration: InputDecoration(
                  hintText: hintText,
                  prefixIcon:
                      prefixIcon != null ? Icon(prefixIcon) : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        color: Colors.green, width: 1.0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
      ],
    );
  }
}