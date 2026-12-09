import 'dart:core' hide Match;

import 'package:dotted_border/dotted_border.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/extensions/extensions.dart';
import 'package:tallee/core/haptics.dart';
import 'package:tallee/core/theme/app_colors.dart';
import 'package:tallee/core/theme/app_spacing.dart';
import 'package:tallee/data/models/models.dart';
import 'package:tallee/l10n/generated/app_localizations.dart';
import 'package:tallee/presentation/utils/navigation/adaptive_page_route.dart';
import 'package:tallee/presentation/utils/navigation/route_names.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_receive/data_association/preview_match_view.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_receive/import_file/choose_match_file_widget.dart';
import 'package:tallee/presentation/views/main_menu/match_view/match_receive/import_file/display_selected_file_widget.dart';
import 'package:tallee/presentation/widgets/buttons/buttons.dart';
import 'package:tallee/services/remote_share_service.dart';

class ImportFileCard extends StatefulWidget {
  const ImportFileCard({super.key, this.initialFilePath});

  final String? initialFilePath;

  @override
  State<ImportFileCard> createState() => _ImportFileCardState();
}

class _ImportFileCardState extends State<ImportFileCard> {
  bool _wasImportSuccessful = false;
  ImportResult? _lastResult;
  String? _fileName;

  Color? _dottedBorderColor;

  late ({ImportResult result, Match? match, String filePath}) _data;

  @override
  void initState() {
    super.initState();
    if (widget.initialFilePath != null) loadInitialFile();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return Column(
      children: [
        const SizedBox(height: 50),
        Padding(
          padding: AppSpacing.standardMargin.copyWith(left: 25, right: 25),
          child: GestureDetector(
            onTap: () async {
              Haptics.selectionClick();
              _data = await RemoteShareService().chooseFileToImport();
              processFile(_data);
            },
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: const Radius.circular(12),
                dashPattern: [10, 5],
                strokeWidth: 3,
                color:
                    _dottedBorderColor ?? context.talleeColors.boxBorderColor,
              ),
              child: Container(
                width: MediaQuery.widthOf(context) * 0.9,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
                ),
                decoration: BoxDecoration(
                  color: context.talleeColors.boxColor,
                  borderRadius: AppColors.standardBorderRadiusAll,
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) =>
                          FadeTransition(
                            opacity: animation,
                            child: ScaleTransition(
                              scale: animation.drive(
                                Tween<double>(
                                  begin: 0.95,
                                  end: 1.0,
                                ).chain(CurveTween(curve: Curves.easeOut)),
                              ),
                              child: child,
                            ),
                          ),
                  child: !_wasImportSuccessful
                      ? ChooseMatchFileWidget(loc: loc, lastResult: _lastResult)
                      : DisplaySelectedFileWidget(
                          match: _data.match!,
                          fileName: _fileName,
                          showDetails: false,
                        ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            loc.import_file_instruction,
            overflow: TextOverflow.visible,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: context.talleeColors.textColor.withAlpha(225),
              fontSize: 14,
            ),
            softWrap: true,
          ),
        ),
        const Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: BottomAnimatedButton(
                text: loc.import_match,
                sizeRelativeToWidth: 0.9,
                onPressed: _wasImportSuccessful
                    ? () {
                        Navigator.push(
                          context,
                          adaptivePageRoute(
                            settings: const RouteSettings(
                              name: RouteNames.previewMatchView,
                            ),
                            builder: (_) =>
                                PreviewMatchView(match: _data.match!),
                            fullscreenDialog: true,
                          ),
                        );
                      }
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Loads a file if initialFilePath was provided
  Future<void> loadInitialFile() async {
    final data = await RemoteShareService().loadMatchFromFile(
      widget.initialFilePath!,
    );
    processFile(data);
  }

  void processFile(
    ({ImportResult result, Match? match, String filePath}) data,
  ) {
    _lastResult = data.result;
    if (data.result.isSuccess) {
      _wasImportSuccessful = true;
      setState(() => _dottedBorderColor = context.talleeColors.successColor);
      Haptics.successNotification();
    } else {
      _wasImportSuccessful = false;
      setState(
        () => _dottedBorderColor = data.result.isCanceled
            ? null
            : context.talleeColors.errorColor,
      );
      if (!data.result.isCanceled) {
        Haptics.errorNotification();
      }
    }

    final path = data.filePath;
    _fileName = path.split('/').last;
  }
}
