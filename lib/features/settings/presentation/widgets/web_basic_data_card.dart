import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/model/basic_data_card_model.dart';

class WebBasicDataCard extends StatefulWidget {
  final BasicDataCardModel data;

  const WebBasicDataCard({super.key, required this.data});

  @override
  State<WebBasicDataCard> createState() => _WebBasicDataCardState();
}

class _WebBasicDataCardState extends State<WebBasicDataCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? widget.data.color.withValues(alpha: 0.4)
                : Colors.grey.withValues(alpha: 0.2),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: _isHovered
                  ? widget.data.color.withValues(alpha: 0.15)
                  : Colors.black.withValues(alpha: 0.03),
              blurRadius: _isHovered ? 12 : 6,
              offset: Offset(0, _isHovered ? 4 : 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(context, widget.data.routeName);
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon Container
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: widget.data.color.withValues(
                            alpha: _isHovered ? 0.15 : 0.1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          widget.data.icon,
                          size: 24,
                          color: widget.data.color,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Title
                      Text(
                        widget.data.title,
                        style: AppTextStyles.font16BlackW600.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _isHovered
                              ? widget.data.color
                              : Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      // Description
                      Flexible(
                        child: Text(
                          widget.data.description,
                          style: AppTextStyles.font12GreyW500.copyWith(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                  // Arrow Icon at bottom
                  Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedRotation(
                      duration: const Duration(milliseconds: 200),
                      turns: _isHovered ? -0.05 : 0,
                      child: Icon(
                        Icons.arrow_back_ios_rounded,
                        size: 16,
                        color: _isHovered
                            ? widget.data.color
                            : Colors.grey[400],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
