import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

class WebHeader extends StatelessWidget {
  final String title;
  final IconData? leadingIcon;
  final bool showBackButton;
  const WebHeader({
    super.key,
    required this.title,
    this.leadingIcon,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 28,
                color: Colors.black87,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          leadingIcon == null
              ? const SizedBox.shrink()
              : const SizedBox(width: 16),
          if (leadingIcon != null)
            Icon(leadingIcon, size: 32, color: Colors.black87),
          const SizedBox(width: 16),
          Text(
            title,
            style: AppTextStyles.font20BlackW700.copyWith(fontSize: 24),
          ),
        ],
      ),
    );
  }
}
