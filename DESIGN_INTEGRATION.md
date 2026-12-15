# Intégration du design system MedRoute

Cette archive est une proposition additive pour le dépôt `Alias10294/MedRoute`. Elle reprend le `DESIGN.md` existant et utilise `package:material_ui/material_ui.dart`, déjà déclaré dans le `pubspec.yaml`. Aucun package supplémentaire.

## Installation

1. Copier `lib/core/design/`, `lib/design_preview.dart`, `test/design/` et `docs/design/DESIGN.md` dans le dépôt. Si la documentation existe déjà, fusionner les éventuels changements.
2. Dans `lib/main.dart`, remplacer `import 'core/theme/app_theme.dart';` par `import 'core/design/design.dart';`.
3. Dans `MaterialApp.router`, remplacer `theme: AppTheme.highContrastLight,` par :

```dart
theme: AppTheme.light,
darkTheme: AppTheme.dark,
themeMode: ThemeMode.system,
```

4. Adapter les écrans existants : remplacer les couleurs codées en dur et les boutons de terrain. En particulier, les `ElevatedButton` de `site_pickup_screen.dart` ne seront plus automatiquement de taille 64 et largeur infinie : utiliser `LargeActionButton` ou définir des contraintes locales. Conserver les couleurs métier des tubes. Ne supprimer `lib/core/theme/app_theme.dart` qu'après avoir migré tous ses imports.
5. Vérifier :

```sh
flutter pub get
dart format lib/core/design lib/design_preview.dart test/design
flutter analyze
flutter test
flutter run -t lib/design_preview.dart
```

Pour lancer sur Chrome, le support Web doit d'abord être configuré (`flutter create --platforms=web .` à examiner et committer séparément). La galerie n'importe pas le code coursier ni le stockage. Le support Web de l'application principale reste à traiter indépendamment.

## Exemple d'utilisation

```dart
import 'package:medroute/core/design/design.dart';

// Dans build :
final colors = context.colors;
final semantic = context.semanticColors;

// Exemple de widget de présentation, avec des textes localisés en production.
const StatusBadge(label: 'Validé', tone: StatusTone.success);
const StatusBanner(
  title: 'Hors ligne',
  message: 'Les données sont enregistrées localement.',
  tone: StatusTone.offline,
);
```

## Limites

L'archive ne modifie pas le dépôt, ni le routeur, ni les écrans existants. Elle ne contient pas les shells métier, la navigation, les maquettes définitives ou les widgets métier (tubes, tournées, etc.). La galerie est indépendante du point d'entrée de production. Les palettes et tokens sont des choix initiaux. Aucun SDK Flutter/Dart n'étant disponible dans l'environnement de préparation, le code et les tests fournis n'ont pas été compilés ni exécutés. Les tests de contraste ciblent les couples de couleurs de premier plan/fond principaux et sémantiques, pas tous les états interactifs ou la conformité globale d'accessibilité.
