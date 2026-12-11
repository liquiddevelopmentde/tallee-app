import 'package:material_ui/material_ui.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/presentation/widgets/pull_down_menu/pull_down_menu.dart';
import 'package:tallee/presentation/widgets/pull_down_menu/pull_down_menu_tile.dart';

export 'pull_down_menu_tile.dart';

class PullDownMenuButton extends StatelessWidget {
  /// A custom pull-down menu.
  /// - [items]: The tiles to display in the menu.
  /// - [icon]: The icon for the trigger button. Defaults to a vertical ellipsis.
  /// - [minMenuWidth]: The minimum width of the opened menu.
  /// - [maxMenuWidth]: The maximum width of the opened menu.
  PullDownMenuButton({
    super.key,
    required this.items,
    this.icon = const Icon(Icons.more_vert),
    this.minMenuWidth = 200,
    this.maxMenuWidth = 300,
  }) : assert(minMenuWidth > 0, 'minMenuWidth must be greater than 0'),
       assert(
         maxMenuWidth >= minMenuWidth,
         'maxMenuWidth must not be smaller than minMenuWidth',
       ),
       assert(items.isNotEmpty, 'items must not be empty');

  final List<PullDownMenuTile> items;
  final Widget icon;
  final double minMenuWidth;
  final double maxMenuWidth;

  @override
  Widget build(BuildContext context) {
    final buttonKey = GlobalKey();

    return HapticIconButton(
      key: buttonKey,
      icon: icon,
      onPressed: () => open(context, buttonKey),
    );
  }

  void open(BuildContext context, GlobalKey buttonKey) {
    final navigator = Navigator.of(context);
    final button = buttonKey.currentContext!.findRenderObject()! as RenderBox;
    final overlay = navigator.overlay!.context.findRenderObject()! as RenderBox;

    final buttonRect = Rect.fromPoints(
      button.localToGlobal(Offset.zero, ancestor: overlay),
      button.localToGlobal(
        button.size.bottomRight(Offset.zero),
        ancestor: overlay,
      ),
    );

    navigator.push(
      PullDownMenu(
        buttonRect: buttonRect,
        items: items,
        minMenuWidth: minMenuWidth,
        maxMenuWidth: maxMenuWidth,
      ),
    );
  }
}
