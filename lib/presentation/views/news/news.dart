import 'package:material_ui/material_ui.dart';
import 'package:tallee/core/enums.dart';
import 'package:tallee/data/dto/news_item.dart';

final news = {
  NewsItem(
    icon: Icons.auto_awesome_rounded,
    iconColor: AppColor.green,
    localizedHeading: {
      'de': 'Verbesserungen & Fixes',
      'en': 'Improvements & Fixes',
    },
    localizedText: {
      'de': 'Fehlerbehebung für falsch gespeicherte Punktestände, ungewollte Animationen und Darstellung von Text. Außerdem wurde die Logo-Animation beim Start der App verkürzt.',
      'en': 'Fixes for incorrectly saved scores, unintended animations, and text display. Additionally, the startup logo animation has been shortened.',
    },
  ),
  NewsItem(
    icon: Icons.text_snippet,
    iconColor: AppColor.yellow,
    localizedHeading: {
      'de': 'Texte & Rechtschreibung',
      'en': 'Texts & Grammar',
    },
    localizedText: {
      'de': 'Es wurden diverse Texte überarbeitet und Rechtschreibung korrigiert.',
      'en': 'Various texts were revised and spelling errors were corrected.',
    },
  ),
  NewsItem(
    icon: Icons.feedback_rounded,
    iconColor: AppColor.blue,
    localizedHeading: {'de': 'Feedback & Fehler', 'en': 'Feedback & Bugs'},
    localizedText: {
      'de': 'Hast du Wünsche oder einen Fehler gefunden? Melde dich gerne über den Feedback-Button in den Einstellungen!',
      'en': 'Have suggestions or found a bug? Feel free to reach out via the feedback button in settings!',
    },
  ),
};
