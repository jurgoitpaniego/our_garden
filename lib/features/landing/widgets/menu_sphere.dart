import 'package:flutter/material.dart';
import 'package:our_garden/features/landing/models/menu_sphere.dart';

class MenuSphereStage extends StatelessWidget {
  const MenuSphereStage({
    super.key,
    required this.controller,
    required this.items,
    required this.config,
    this.onItemTap,
  });

  final PageController controller;
  final List<MenuSphereItem> items;
  final MenuSphereConfig config;
  final ValueChanged<MenuSphereItem>? onItemTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        MenuSphereCarousel(
          controller: controller,
          items: items,
          config: config,
          onItemTap: onItemTap,
        ),
        PageView.builder(
          controller: controller,
          itemCount: items.length,
          physics: config.scrollPhysics,
          itemBuilder: (context, index) {
            return const SizedBox.expand();
          },
        ),
      ],
    );
  }
}

class MenuSphereCarousel extends StatelessWidget {
  const MenuSphereCarousel({
    super.key,
    required this.controller,
    required this.items,
    required this.config,
    this.onItemTap,
  });

  final PageController controller;
  final List<MenuSphereItem> items;
  final MenuSphereConfig config;
  final ValueChanged<MenuSphereItem>? onItemTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final page = controller.hasClients && controller.page != null
                ? controller.page!
                : controller.initialPage.toDouble();
            final spacing = constraints.maxWidth * config.spacingFactor;
            final indices = List<int>.generate(items.length, (index) => index)
              ..sort((a, b) {
                final aDistance = (page - a).abs();
                final bDistance = (page - b).abs();
                return bDistance.compareTo(aDistance);
              });

            return Stack(
              alignment: Alignment.center,
              children: [
                for (final index in indices)
                  MenuSphereBubble(
                    item: items[index],
                    distance: page - index,
                    spacing: spacing,
                    config: config,
                    onItemTap: onItemTap,
                  ),
              ],
            );
          },
        );
      },
    );
  }
}

class MenuSphereBubble extends StatelessWidget {
  const MenuSphereBubble({
    super.key,
    required this.item,
    required this.distance,
    required this.spacing,
    required this.config,
    this.onItemTap,
  });

  final MenuSphereItem item;
  final double distance;
  final double spacing;
  final MenuSphereConfig config;
  final ValueChanged<MenuSphereItem>? onItemTap;

  @override
  Widget build(BuildContext context) {
    final absDistance = distance.abs();
    final scale =
        (1 - (absDistance * 0.2)).clamp(config.minScale, 1.0).toDouble();
    final opacity =
        (1 - (absDistance * 0.35)).clamp(config.minOpacity, 1.0).toDouble();
    final translateX = distance * spacing;
    final translateY = absDistance * config.depthOffset;
    final isCentered = absDistance < 0.5;
    final tapTarget = onItemTap != null ? () => onItemTap!(item) : item.onTap;
    final isTapEnabled = tapTarget != null &&
        (config.allowOffCenterTap || isCentered);

    return Positioned.fill(
      child: Opacity(
        opacity: opacity,
        child: Transform.translate(
          offset: Offset(translateX, translateY),
          child: Transform.scale(
            scale: scale,
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: isTapEnabled ? () => tapTarget.call() : null,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: config.bubbleSize,
                      width: config.bubbleSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const RadialGradient(
                          center: Alignment(-0.2, -0.3),
                          radius: 0.9,
                          colors: [
                            Color(0xFFF9F1E6),
                            Color(0xFFD8C6B2),
                            Color(0xFFB08B6F),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFB08B6F).withOpacity(0.35),
                            blurRadius: 32,
                            spreadRadius: 4,
                            offset: const Offset(0, 18),
                          ),
                        ],
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFEFE2D6), Color(0xFFCDB6A1)],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: const Color(0xFF4B3A2A),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF6C4F3D),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
