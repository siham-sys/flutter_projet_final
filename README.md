# flutter_projet_final

# 🇩🇿 DzTrip – Découvrez l'Algérie

## 1. Présentation du projet

DzTrip est une application touristique développée avec Flutter.
Elle permet de découvrir les destinations touristiques en Algérie,
de consulter les lieux à visiter et de planifier un voyage personnalisé.

L'application est basée sur le prototype réalisé avec Figma
dans le cadre de l'atelier 3.

## 2. Technologies utilisées

- Flutter
- Dart
- Figma
- Visual Studio Code
- Git et GitHub
- Google Chrome

## 3. Interfaces de l'application

L'application contient huit interfaces :

1. Accueil
2. Recherche
3. Détails d'une destination
4. Carte des destinations
5. Mes favoris
6. Mon voyage
7. Ajouter une étape
8. Modifier une étape

## 4. Fonctionnalités

- Affichage des destinations populaires.
- Recherche des villes.
- Filtrage par catégorie : plage, nature, culture et histoire.
- Consultation des détails des destinations.
- Ajout et suppression des favoris.
- Consultation de la carte de l'Algérie.
- Zoom et déplacement sur la carte.
- Création d'un itinéraire personnalisé.
- Ajout, modification et suppression des étapes.
- Confirmation avant la suppression.
- Validation des formulaires.
- Navigation entre les interfaces.

## 5. Architecture du projet

```text
flutter_projet_final/
├── assets/
│   └── images/
├── lib/
│   ├── models/
│   │   ├── destination.dart
│   │   └── etape.dart
│   ├── services/
│   │   ├── destination_service.dart
│   │   ├── favoris_service.dart
│   │   └── itineraire_service.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── search_screen.dart
│   │   ├── details_screen.dart
│   │   ├── map_screen.dart
│   │   ├── favoris_screen.dart
│   │   ├── itineraire_screen.dart
│   │   ├── ajouter_etape_screen.dart
│   │   └── modifier_etape_screen.dart
│   ├── widgets/
│   │   └── bottom_navigation.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## 6. Installation et exécution

Cloner le dépôt GitHub :

```bash
git clone https://github.com/siham-sys/flutter_projet_final.git
```

Accéder au projet :

```bash
cd flutter_projet_final
```

Installer les dépendances :

```bash
flutter pub get
```

Lancer l'application sur Chrome :

```bash
flutter run -d chrome
```

## 7. Prototype Figma

[Consulter le prototype DzTrip](https://www.figma.com/design/6gl0nImbAWeP67AMrDEDQ0/Atelier_3?node-id=0-1)

## 8. Gestion des données

Les destinations, les favoris et les étapes du voyage sont
gérés à l'aide de listes en mémoire.

L'utilisateur peut ajouter, modifier et supprimer les étapes
de son itinéraire pendant l'utilisation de l'application.

Les modifications ne sont pas conservées après la fermeture
complète de l'application.

La carte est une illustration interactive avec zoom,
et non un système de navigation GPS.

## 9. Tests et validation

Les fonctionnalités principales ont été testées sur Google Chrome.

La commande suivante a été utilisée pour vérifier le code :

```bash
flutter analyze
```

Résultat obtenu :

```text
No issues found!
```

## 10. Gestion des versions

Git et GitHub ont été utilisés pendant le développement.
Chaque fonctionnalité importante a fait l'objet d'un commit
distinct avec un message descriptif.

## 11. Conclusion

Ce projet permet de mettre en pratique les connaissances
acquises en développement Flutter, notamment la navigation,
les formulaires, la gestion des données et la création
d'interfaces utilisateur.

DzTrip propose une manière simple et interactive de découvrir
les destinations touristiques de l'Algérie.
