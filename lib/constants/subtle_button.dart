import 'package:flutter/material.dart';
import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/app_fontsize.dart';
import 'package:menestral/constants/app_shadows.dart';


enum SubtleButtonType {
  brand,
  information, 
  error,
  success,
  warning,
}


enum SubtleButtonWidth { full, wrap }

class SubtleButton extends StatefulWidget {
  final String text;
  final IconData? leftIcon;
  final SubtleButtonType type;
  final SubtleButtonWidth width;
  final VoidCallback? onPressed;

  const SubtleButton({
    super.key,
    required this.text,
    this.leftIcon,
    this.type = SubtleButtonType.brand,
    this.width = SubtleButtonWidth.full,
    this.onPressed,
  });

  @override
  State<SubtleButton> createState() => _SubtleButtonState();
}

class _SubtleButtonState extends State<SubtleButton> {
  bool _isPressed = false;

 
  Color _getBackgroundColor(bool isPressed, bool isDisabled) {
   
    if (isDisabled || !isPressed) {
      return Colors.transparent;
    }

   
    switch (widget.type) {
      case SubtleButtonType.brand:
        return AppColors.semantics.surface.secondaryActionPressed;
      case SubtleButtonType.information:
        return AppColors.semantics.surface.information;
      case SubtleButtonType.error:
        return AppColors.semantics.surface.error;
      case SubtleButtonType.success:
        return AppColors.semantics.surface.success;
      case SubtleButtonType.warning:
        return AppColors.semantics.surface.warning;
    }
  }

 
  Color _getTextIconColor(bool isPressed, bool isDisabled) {
    if (isDisabled) {
      return AppColors.semantics.text.onDisabled;
    }

   
    switch (widget.type) {
      case SubtleButtonType.brand:
        return AppColors.semantics.text.action;
      case SubtleButtonType.information:
        return AppColors.semantics.text.information;
      case SubtleButtonType.error:
        return AppColors.semantics.text.error;
      case SubtleButtonType.success:
        return AppColors.semantics.text.success;
      case SubtleButtonType.warning:
        return AppColors.semantics.text.warning;
    }
  }

  List<BoxShadow>? _getBoxShadow(bool isPressed, bool isDisabled) {
    if (isDisabled || !isPressed) {
      return null;
    }
   
    return AppShadows.buttonShadow;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = widget.onPressed == null;

    return GestureDetector(
      onTapDown: (_) {
        if (!isDisabled) {
          setState(() {
            _isPressed = true;
          });
        }
      },
      onTapUp: (_) {
        if (!isDisabled) {
          setState(() {
            _isPressed = false;
          });
        }
      },
      onTapCancel: () {
        if (!isDisabled) {
          setState(() {
            _isPressed = false;
          });
        }
      },
      onTap: isDisabled ? null : widget.onPressed,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
        decoration: BoxDecoration(
          color: _getBackgroundColor(_isPressed, isDisabled),
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: _getBoxShadow(_isPressed, isDisabled)
        ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leftIcon != null)
                Padding(
                  padding: EdgeInsets.only(right: 8.0),
                  child: Icon(
                    widget.leftIcon,
                    size: 20.0,
                    color: _getTextIconColor(_isPressed, isDisabled),
                  ),
                ),
              Text(
                widget.text,
                style: TextStyle(
                  fontSize: Fontsize.h3,
                  fontWeight: FontWeight.bold,
                  color: _getTextIconColor(_isPressed, isDisabled),
                ),
              ),
            ],
          ),
        ),
    );
  }
}