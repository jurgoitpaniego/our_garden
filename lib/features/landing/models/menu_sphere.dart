import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

@immutable
class MenuSphereItem {
  const MenuSphereItem({
    required this.id,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final String id;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
}

@immutable
class MenuSphereConfig {
  const MenuSphereConfig({
    this.backgroundRiveAsset = 'assets/rive/vehicles.riv',
    this.backgroundOpacity = 0.18,
    this.spacingFactor = 0.32,
    this.minScale = 0.7,
    this.minOpacity = 0.0,
    this.depthOffset = 18,
    this.bubbleSize = 220,
    this.allowOffCenterTap = false,
    this.viewportFraction = 1.0,
    this.scrollPhysics = const PageScrollPhysics(),
  });

  final String backgroundRiveAsset;
  final double backgroundOpacity;
  final double spacingFactor;
  final double minScale;
  final double minOpacity;
  final double depthOffset;
  final double bubbleSize;
  final bool allowOffCenterTap;
  final double viewportFraction;
  final ScrollPhysics scrollPhysics;
}
