# MedRoute — Design

Ce document définit les conventions visuelles communes aux interfaces coursier et administrateur de MedRoute. Il sert de référence pour la conception des maquettes et l'implémentation des interfaces Flutter.

## Palette

L'identité visuelle de MedRoute s'inspire des couleurs de la Trauma Team de *Cyberpunk 2077*, sans reprendre son esthétique futuriste. Elle associe le cyan médical, le bleu nuit et le rouge d'urgence à des surfaces neutres, afin de proposer une interface sobre, lisible et adaptée au contexte médical.

Les deux espaces partagent la même palette. Les couleurs sont définies par leur rôle dans l'interface, indépendamment du thème clair ou sombre.

### Couleurs principales

| Rôle Flutter | Thème clair | Thème sombre | Utilisation |
| --- | --- | --- | --- |
| `primary` | `#2AA7B8` | `#65D1DF` | Actions principales, éléments actifs et identité visuelle |
| `onPrimary` | `#1C2731` | `#102E35` | Texte et icônes sur la couleur principale |
| `primaryContainer` | `#D9F3F6` | `#164C54` | Conteneurs et mises en évidence |
| `onPrimaryContainer` | `#164C54` | `#D9F3F6` | Contenu des conteneurs principaux |
| `secondary` | `#1D3557` | `#AFC6E5` | Actions secondaires et accents structurels |
| `onSecondary` | `#FFFFFF` | `#1D3557` | Texte et icônes sur la couleur secondaire |
| `secondaryContainer` | `#DCE6F2` | `#263F60` | Conteneurs secondaires |
| `onSecondaryContainer` | `#1D3557` | `#DCE6F2` | Contenu des conteneurs secondaires |

### Surfaces et contrastes

| Rôle Flutter | Thème clair | Thème sombre | Utilisation |
| --- | --- | --- | --- |
| `surface` | `#F6F8FA` | `#111A22` | Fond général |
| `surfaceContainerLow` | `#FFFFFF` | `#19252F` | Cartes et panneaux |
| `surfaceContainer` | `#E9EFF3` | `#22313D` | Sections et conteneurs distincts |
| `onSurface` | `#1C2731` | `#EDF3F7` | Texte et icônes principaux |
| `onSurfaceVariant` | `#61707D` | `#B0BEC9` | Texte et icônes secondaires |
| `outline` | `#7A8894` | `#8999A6` | Contours fonctionnels |
| `outlineVariant` | `#D5DEE6` | `#354552` | Séparateurs et bordures décoratives |

### Couleurs sémantiques

Ces couleurs communiquent un état fonctionnel et ne doivent pas être utilisées à des fins purement décoratives.

| Rôle | Thème clair | Thème sombre | Utilisation |
| --- | --- | --- | --- |
| `error` | `#CC3A36` | `#FFB4AB` | Erreurs, échecs et actions destructives |
| `onError` | `#FFFFFF` | `#690005` | Contenu sur un fond d'erreur |
| `errorContainer` | `#F9D9D8` | `#8C211F` | Fond des messages d'erreur |
| `onErrorContainer` | `#8C211F` | `#F9D9D8` | Contenu des messages d'erreur |
| `urgent` | `#CC3A36` | `#FFB4AB` | Courses urgentes et alertes critiques |
| `success` | `#237A4D` | `#76D6A0` | Collectes validées et opérations réussies |
| `warning` | `#E39A2D` | `#F5BB63` | Retards et avertissements |
| `info` | `#1C7F8D` | `#65D1DF` | Informations et synchronisation |
| `offline` | `#61707D` | `#B0BEC9` | Indication de fonctionnement hors ligne |

### Règles d'utilisation

- Privilégier les surfaces neutres et réserver le cyan aux actions principales et aux éléments actifs.
- Employer le rouge avec parcimonie, exclusivement pour les urgences, erreurs et actions destructives.
- Utiliser les couleurs `on*` pour le texte et les icônes placés sur les fonds correspondants. En particulier, le cyan principal du thème clair doit être associé à un texte foncé plutôt qu'à un texte blanc.
- Ne jamais communiquer un état uniquement par sa couleur : l'accompagner d'un libellé et, lorsque pertinent, d'une icône.
- Vérifier le contraste des textes et des éléments interactifs dans les deux thèmes, notamment pour l'utilisation en extérieur. Viser au minimum un rapport de 4,5:1 pour les textes courants.
- Distinguer les couleurs de l'interface des couleurs des bouchons de tubes, qui sont des données métier configurables par l'administrateur.

### Intégration Flutter

Les couleurs communes doivent être centralisées dans les `ColorScheme` clair et sombre de l'application, puis accessibles via `Theme.of(context).colorScheme`.

Les rôles supplémentaires (`urgent`, `success`, `warning`, `info`, `offline`) peuvent être exposés au moyen d'une `ThemeExtension` commune aux deux interfaces.

Les widgets ne doivent pas déclarer directement de valeurs hexadécimales pour les couleurs du thème. Les couleurs des données métier constituent une exception à cette convention.

> Les valeurs de cette palette constituent une proposition initiale à valider sur les maquettes, notamment pour les états interactifs et le thème sombre.

## Typographie

La typographie Material est conservée (police système, tailles et mise à l'échelle). Les titres et libellés principaux reçoivent une graisse plus marquée via `AppTypography`. Utiliser `Theme.of(context).textTheme` ou `context.typography`.

## Espacements et formes

| Token | Valeur (dp) |
| --- | ---: |
| `AppSpacing.xs` | 4 |
| `AppSpacing.sm` | 8 |
| `AppSpacing.md` | 16 |
| `AppSpacing.lg` | 24 |
| `AppSpacing.xl` | 32 |
| `AppSpacing.xxl` | 48 |
| `AppRadius.sm` | 6 |
| `AppRadius.md` | 12 |
| `AppRadius.lg` | 16 |

Les actions courantes visent une zone tactile d'au moins 48 dp. Les actions de terrain principales utilisent `LargeActionButton` (hauteur minimale 64 dp), sans imposer cette taille aux interfaces administratives.

## Couleurs complémentaires implémentées

Les rôles suivants complètent la palette initiale. Les autres rôles Material non explicités sont générés par `ColorScheme.fromSeed`.

| Rôle | Clair | Sombre |
| --- | --- | --- |
| `surfaceContainerLowest` | `#FFFFFF` | `#0C141B` |
| `surfaceContainerHigh` | `#E0E7EC` | `#293946` |
| `surfaceContainerHighest` | `#D5DEE6` | `#354552` |
| `tertiary` | `#1C7F8D` | `#65D1DF` |
| `onTertiary` | `#FFFFFF` | `#102E35` |
| `tertiaryContainer` | `#D9F3F6` | `#164C54` |
| `onTertiaryContainer` | `#164C54` | `#D9F3F6` |
| `onUrgent` | `#FFFFFF` | `#690005` |
| `onSuccess` | `#FFFFFF` | `#123B28` |
| `onWarning` | `#1C2731` | `#392600` |
| `onInfo` | `#FFFFFF` | `#102E35` |
| `onOffline` | `#FFFFFF` | `#1C2731` |

Les couleurs sémantiques sont ici destinées aux fonds pleins avec leur couleur `on*` associée. Ne pas présumer qu'elles sont toutes lisibles comme texte sur `surface`.

## Composants communs

`StatusBadge`, `StatusBanner`, `FeedbackState`, `LoadingState`, `PageHeader` et `LargeActionButton` constituent une base générique. Les textes viennent des fonctionnalités (via les localisations en production). Les états métier sont convertis en `StatusTone` dans la couche présentation, pas dans le design system.

## Layouts

`PageLayout` définit les marges et la largeur maximale, sans imposer de navigation ni de défilement. `FormLayout` ajoute un contenu défilant pour les formulaires. Breakpoints initiaux : 600 et 1024 dp. Les shells coursier et administrateur sont à définir dans `app/` lorsque leur navigation est validée.

## Aperçu

Lancer `flutter run -t lib/design_preview.dart` sur un appareil configuré pour visualiser le thème et ses composants indépendamment du backend.
