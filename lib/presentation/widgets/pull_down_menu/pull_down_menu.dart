import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/presentation/widgets/pull_down_menu/pull_down_menu_tile.dart';

class PullDownMenu extends PopupRoute<void> {
  /// The [PopupRoute] that positions, animates and renders the menu surface for a
  /// [PullDownMenu] relative to its trigger button.
  /// - [buttonRect]: The trigger button's rect in overlay coordinates.
  /// - [items]: The tiles to render inside the menu.
  /// - [minMenuWidth]: The minimum width of the opened menu.
  /// - [maxMenuWidth]: The maximum width of the opened menu. Within these bounds
  ///   the menu is as wide as its widest tile; longer labels are truncated.
  PullDownMenu({
    required this.buttonRect,
    required this.items,
    required this.minMenuWidth,
    required this.maxMenuWidth,
  });

  /// The distance the menu keeps to the edges of the screen.
  static const double screenMargin = 8;

  /// The gap between the trigger button and the menu.
  static const double buttonGap = 4;

  final Rect buttonRect;
  final List<PullDownMenuTile> items;
  final double minMenuWidth;
  final double maxMenuWidth;

  @override
  Color? get barrierColor => Colors.black.withValues(alpha: 0.35);

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 180);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
    );

    // The menu width depends on its content, so it is positioned only after
    // it has been measured (and again whenever a submenu changes its width).
    return CustomSingleChildLayout(
      delegate: _PullDownMenuLayout(buttonRect: buttonRect),
      child: FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          alignment: Alignment.topRight,
          scale: Tween<double>(begin: 0.92, end: 1).animate(curved),
          child: menuSurface(context),
        ),
      ),
    );
  }

  Widget menuSurface(BuildContext context) => Material(
    color: Colors.transparent,
    child: Container(
      constraints: BoxConstraints(
        minWidth: minMenuWidth,
        maxWidth: maxMenuWidth,
      ),
      decoration: BoxDecoration(
        color: context.talleeColors.boxColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 50,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topRight,
          // Sizes the menu to its widest tile within the width bounds above.
          child: IntrinsicWidth(
            child: _PullDownMenuContent(initialItems: items),
          ),
        ),
      ),
    ),
  );

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

class _PullDownMenuLayout extends SingleChildLayoutDelegate {
  _PullDownMenuLayout({required this.buttonRect});

  final Rect buttonRect;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints.loose(
        Size(
          constraints.maxWidth - 2 * PullDownMenu.screenMargin,
          constraints.maxHeight,
        ),
      );

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    const margin = PullDownMenu.screenMargin;
    final left = (buttonRect.right - childSize.width).clamp(
      margin,
      size.width - childSize.width - margin,
    );
    return Offset(left, buttonRect.bottom + PullDownMenu.buttonGap);
  }

  @override
  bool shouldRelayout(_PullDownMenuLayout oldDelegate) =>
      buttonRect != oldDelegate.buttonRect;
}

class _PullDownMenuContent extends StatefulWidget {
  const _PullDownMenuContent({required this.initialItems});

  final List<PullDownMenuTile> initialItems;

  @override
  State<_PullDownMenuContent> createState() => _PullDownMenuContentState();
}

class _PullDownMenuContentState extends State<_PullDownMenuContent> {
  late List<PullDownMenuTile> _items;

  @override
  void initState() {
    super.initState();
    _items = widget.initialItems;
  }

  void _openSubmenu(List<PullDownMenuTile> items) {
    setState(() => _items = items);
  }

  @override
  Widget build(BuildContext context) => PullDownMenuScope(
    openSubmenu: _openSubmenu,
    child: Column(
      key: ObjectKey(_items),
      mainAxisSize: MainAxisSize.min,
      children: _items,
    ),
  );
}

/// Lets tiles replace the content of the enclosing [PullDownMenu] with a
/// nested menu without opening a new route. This keeps the barrier in place,
/// so the background does not darken again on switching menus.
class PullDownMenuScope extends InheritedWidget {
  const PullDownMenuScope({
    super.key,
    required this.openSubmenu,
    required super.child,
  });

  /// Replaces the current menu items with the given list of tiles.
  final ValueChanged<List<PullDownMenuTile>> openSubmenu;

  static PullDownMenuScope? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<PullDownMenuScope>();

  @override
  bool updateShouldNotify(PullDownMenuScope oldWidget) =>
      openSubmenu != oldWidget.openSubmenu;
}
