import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class RememberMeCheckbox extends StatefulWidget {
  final Function(bool?) onChanged;

  const RememberMeCheckbox({super.key, required this.onChanged});

  @override
  State<RememberMeCheckbox> createState() => _RememberMeCheckboxState();
}

class _RememberMeCheckboxState extends State<RememberMeCheckbox> {
  bool _value = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: _value,
            onChanged: (value) {
              setState(() {
                _value = value ?? false;
              });
              widget.onChanged(value);
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'Remember me',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
