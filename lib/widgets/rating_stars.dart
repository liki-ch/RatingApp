import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../core/theme/app_theme.dart';

/// Reusable star rating widget
class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final bool allowHalfRating;
  final bool ignoreGestures;
  final Function(double)? onRatingUpdate;
  final Color? color;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 20.0,
    this.allowHalfRating = true,
    this.ignoreGestures = true,
    this.onRatingUpdate,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: rating,
      minRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: allowHalfRating,
      ignoreGestures: ignoreGestures,
      itemCount: 5,
      itemSize: size,
      itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
      itemBuilder: (context, _) => Icon(
        Icons.star,
        color: color ?? AppTheme.starColor,
      ),
      onRatingUpdate: onRatingUpdate ?? (rating) {},
    );
  }
}

/// Display rating with stars and text
class RatingDisplay extends StatelessWidget {
  final double rating;
  final double starSize;
  final double textSize;
  final Color? textColor;
  final bool showRatingText;

  const RatingDisplay({
    super.key,
    required this.rating,
    this.starSize = 16.0,
    this.textSize = 14.0,
    this.textColor,
    this.showRatingText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RatingStars(
          rating: rating,
          size: starSize,
        ),
        if (showRatingText) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: textSize,
              fontWeight: FontWeight.w500,
              color: textColor ?? AppTheme.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}

/// Interactive rating widget for user input
class InteractiveRating extends StatefulWidget {
  final double initialRating;
  final Function(double) onRatingChanged;
  final double size;
  final String? label;

  const InteractiveRating({
    super.key,
    this.initialRating = 0.0,
    required this.onRatingChanged,
    this.size = 30.0,
    this.label,
  });

  @override
  State<InteractiveRating> createState() => _InteractiveRatingState();
}

class _InteractiveRatingState extends State<InteractiveRating> {
  late double _currentRating;

  @override
  void initState() {
    super.initState();
    _currentRating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
        ],
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            RatingStars(
              rating: _currentRating,
              size: widget.size,
              ignoreGestures: false,
              onRatingUpdate: (rating) {
                setState(() {
                  _currentRating = rating;
                });
                widget.onRatingChanged(rating);
              },
            ),
            const SizedBox(width: 8),
            Text(
              _currentRating > 0 ? _currentRating.toStringAsFixed(1) : 'Rate this',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: _currentRating > 0 ? AppTheme.textPrimary : AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
