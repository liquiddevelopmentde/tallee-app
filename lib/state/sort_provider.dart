import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/services/shared_preferences_service.dart';

class SortProvider extends ChangeNotifier {
  ({SortCriterion criterion, SortDirection direction}) getSorting(Type view) =>
      SharedPreferencesService.getSorting(view);

  void setSorting(
    Type view, {
    SortCriterion? criterion,
    SortDirection? direction,
  }) {
    final current = getSorting(view);
    SharedPreferencesService.setSorting(
      view: view,
      criterion: criterion ?? current.criterion,
      direction: direction ?? current.direction,
    );
    notifyListeners();
  }
}
