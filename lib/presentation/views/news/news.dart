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
      'de': 'Punktestände werden jetzt zuverlässig gespeichert, Animationen laufen flüssiger und Texte werden sauber dargestellt. Außerdem startet die App jetzt schneller.',
      'en': 'Scores are now saved reliably, animations run more smoothly, and text is displayed cleanly. Plus, the app now starts faster.',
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
