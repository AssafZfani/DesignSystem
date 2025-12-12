import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/fonts/fonts.dart';
import 'package:mobile_design/widgetbook.directories.g.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WidgetbookApp());
}

@widgetbook.App()
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => Widgetbook.material(
    // Use the generated directories variable
    directories: directories,
    addons: [
      InspectorAddon(enabled: true),
      MaterialThemeAddon(
        themes: [
          WidgetbookTheme(
            name: 'Light',
            data: ThemeData(
              scaffoldBackgroundColor: DSColors.neutral_0,
              brightness: Brightness.light,
              fontFamily: Fonts.sf_hebrew,
            ),
          ),
          WidgetbookTheme(
            name: 'Dark',
            data: ThemeData(
              brightness: Brightness.dark,
              fontFamily: Fonts.sf_hebrew,
            ),
          ),
        ],
      ),
      TextScaleAddon(min: 1, max: 2),
      LocalizationAddon(
        locales: [const Locale('en', 'US'), const Locale('he', 'IL')],
        localizationsDelegates: [
          DefaultWidgetsLocalizations.delegate,
          DefaultMaterialLocalizations.delegate,
        ],
      ),
    ],
  );
}
