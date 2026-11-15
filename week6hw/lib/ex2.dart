import 'package:flutter/material.dart';

enum ButtonType {
  primary(Colors.blue),
  secondary(Colors.green),
  disabled(Colors.grey);

  final Color backgroundColor;

  const ButtonType(this.backgroundColor);
}

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType type;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.type = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, color: Colors.white, size: 20);
    final labelWidget = Text(
      label,
      style: const TextStyle(color: Colors.white, fontSize: 16),
    );

    final List<Widget> children = iconPosition == IconPosition.left
        ? [iconWidget, const SizedBox(width: 8), labelWidget]
        : [labelWidget, const SizedBox(width: 8), iconWidget];

    return Container(
      color: type.backgroundColor,
      height: 50,
      width: double.infinity,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: children,
        ),
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CustomButton(
                label: 'Submit',
                icon: Icons.check,
                type: ButtonType.primary,
              ),
              SizedBox(height: 16),
              CustomButton(
                label: 'Time',
                icon: Icons.access_time,
                iconPosition: IconPosition.right,
                type: ButtonType.secondary,
              ),
              SizedBox(height: 16),
              CustomButton(
                label: 'Account',
                icon: Icons.account_balance_outlined,
                iconPosition: IconPosition.left,
                type: ButtonType.disabled,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}