import 'package:flutter/material.dart';
import 'package:our_garden/features/landing/models/menu_sphere.dart';
import 'package:our_garden/features/landing/widgets/menu_sphere.dart';
import 'package:rive/rive.dart' as rive;

class LandingHomePage extends StatefulWidget {
  const LandingHomePage({
    super.key,
    this.items = defaultMenuSphereItems,
    this.config = const MenuSphereConfig(),
    this.onItemTap,
  });

  final List<MenuSphereItem> items;
  final MenuSphereConfig config;
  final ValueChanged<MenuSphereItem>? onItemTap;

  static const List<MenuSphereItem> defaultMenuSphereItems = [
    MenuSphereItem(
      id: 'drift',
      title: 'Drift',
      subtitle: 'Start a calm session',
    ),
    MenuSphereItem(
      id: 'garden',
      title: 'Garden',
      subtitle: 'Grow with friends',
    ),
    MenuSphereItem(
      id: 'social',
      title: 'Social',
      subtitle: 'Join a co-op lounge',
    ),
    MenuSphereItem(
      id: 'settings',
      title: 'Settings',
      subtitle: 'Tune the vibe',
    ),
  ];

  @override
  State<LandingHomePage> createState() => _LandingHomePageState();
}

class _LandingHomePageState extends State<LandingHomePage> {
  late PageController _menuController;

  @override
  void initState() {
    super.initState();
    _menuController = PageController(
      viewportFraction: widget.config.viewportFraction,
    );
  }

  @override
  void didUpdateWidget(LandingHomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.config.viewportFraction != widget.config.viewportFraction) {
      final currentPage = _menuController.hasClients
          ? (_menuController.page?.round() ?? 0)
          : _menuController.initialPage;
      _menuController.dispose();
      _menuController = PageController(
        viewportFraction: widget.config.viewportFraction,
        initialPage: currentPage,
      );
    }
  }

  @override
  void dispose() {
    _menuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _SoftGradientBackdrop(),
          Opacity(
            opacity: widget.config.backgroundOpacity,
            child: rive.RiveAnimation.asset(
              widget.config.backgroundRiveAsset,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _FadedChip(text: 'Our Garden'),
                      _FadedChip(text: 'Online', icon: Icons.wifi),
                    ],
                  ),
                ),
                Expanded(
                  child: MenuSphereStage(
                    controller: _menuController,
                    items: widget.items,
                    config: widget.config,
                    onItemTap: widget.onItemTap,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SoftGradientBackdrop extends StatelessWidget {
  const _SoftGradientBackdrop();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFBF6ED), Color(0xFFEADCD0), Color(0xFFD6C6B8)],
        ),
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _FadedChip extends StatelessWidget {
  const _FadedChip({required this.text, this.icon});

  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F0E6).withOpacity(0.75),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2D1C2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: const Color(0xFF6C4F3D)),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFF6C4F3D),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}
