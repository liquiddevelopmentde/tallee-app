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
      'de': 'Fehlerbehebung für **unbeabsichtigte Kachel-Animationen** in der Spielübersicht sowie Korrektur von Problemen beim **Empfangen von Spielen**.',
      'en': 'Fixed unwanted **tile animations** in the match list and resolved issues when **receiving shared matches**.',
    },
  ),
  NewsItem(
    icon: Icons.feedback_rounded,
    iconColor: AppColor.blue,
    localizedHeading: {'de': 'Feedback & Fehler', 'en': 'Feedback & Bugs'},
    localizedText: {
      'de': 'Hast du Wünsche oder einen Fehler gefunden? Melde dich gerne über den **Feedback-Button** in den Einstellungen!',
      'en': 'Have suggestions or found a bug? Feel free to reach out via the **feedback button** in settings!',
    },
  ),
};
