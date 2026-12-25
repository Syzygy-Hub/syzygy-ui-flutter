import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// Where the dot/icon and connecting line sit relative to a [Timeline]
/// item's content.
enum TimelineItemAlignment { leading, trailing }

/// A single event in a [Timeline].
class TimelineItem {
  const TimelineItem({
    required this.title,
    this.subtitle,
    this.timestamp,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final String? timestamp;
  final IconData? icon;
}

/// A vertical list of events, each with a dot/icon on a connecting vertical
/// line, a title, and optional subtitle/timestamp. Also known as
/// `ActivityFeed` elsewhere in the Syzygy ecosystem.
///
/// The connecting line is drawn with simple fixed-height `Container`
/// segments stacked inside a `Column` of `Row`s, rather than a
/// `CustomPainter` measuring exact dot/text positions — this is a
/// working, not pixel-perfect, connector, which is the right tradeoff for
/// a component whose main job is "a list of things happened in order."
class Timeline extends StatelessWidget {
  const Timeline({
    super.key,
    required this.items,
    this.alignment = TimelineItemAlignment.leading,
    this.dotColor,
    this.lineColor,

    this.theme,
  });

  final List<TimelineItem> items;
  final TimelineItemAlignment alignment;
  final Color? dotColor;
  final Color? lineColor;

  static const double _dotSize = 12;
  static const double _lineWidth = 2;
  static const double _segmentHeight = 32;

  final SyzygyTheme? theme;
  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    final dot = dotColor ?? theme.colors.primary;
    final line = lineColor ?? theme.colors.border;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < items.length; i++)
          _TimelineRow(
            theme: theme,
            item: items[i],
            alignment: alignment,
            dotColor: dot,
            lineColor: line,
            showConnector: i < items.length - 1,
            dotSize: _dotSize,
            lineWidth: _lineWidth,
            segmentHeight: _segmentHeight,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.theme,
    required this.item,
    required this.alignment,
    required this.dotColor,
    required this.lineColor,
    required this.showConnector,
    required this.dotSize,
    required this.lineWidth,
    required this.segmentHeight,
  });

  final SyzygyTheme theme;
  final TimelineItem item;
  final TimelineItemAlignment alignment;
  final Color dotColor;
  final Color lineColor;
  final bool showConnector;
  final double dotSize;
  final double lineWidth;
  final double segmentHeight;

  @override
  Widget build(BuildContext context) {
    final marker = Column(
      children: [
        item.icon != null
            ? Icon(item.icon, size: dotSize + 8, color: dotColor)
            : Container(
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
        if (showConnector)
          Container(width: lineWidth, height: segmentHeight, color: lineColor),
      ],
    );

    final content = Padding(
      padding: EdgeInsets.only(bottom: theme.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            spacing: theme.spacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                item.title,
                style: theme.typography.headline.copyWith(
                  color: theme.colors.onSurface,
                ),
              ),
              if (item.timestamp != null)
                Text(
                  item.timestamp!,
                  style: theme.typography.footnote.copyWith(
                    color: theme.colors.textSecondary,
                  ),
                ),
            ],
          ),
          if (item.subtitle != null) ...[
            SizedBox(height: theme.spacing.xxs),
            Text(
              item.subtitle!,
              style: theme.typography.subheadline.copyWith(
                color: theme.colors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );

    return MergeSemantics(
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: alignment == TimelineItemAlignment.leading
              ? [
                  marker,
                  SizedBox(width: theme.spacing.sm),
                  Expanded(child: content),
                ]
              : [
                  Expanded(child: content),
                  SizedBox(width: theme.spacing.sm),
                  marker,
                ],
        ),
      ),
    );
  }
}
