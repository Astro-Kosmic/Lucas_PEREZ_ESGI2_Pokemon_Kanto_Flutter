# 📘 Pokédex Flutter – Projet Mobile (ESGI 2025)

##  Informations sur l'auteur
- **Nom :** Perez  
- **Prénom :** Lucas  
- **Classe :** ESGI – 2ᵉ année
- **Année :** 2025

---

#  Présentation du projet

Ce projet est un **Pokédex Flutter** développé dans le cadre des travaux pratiques de l'ESGI.  
L’application présente une liste de Pokémon issus de la région de **Kanto** (première génération), avec un affichage moderne et une navigation complète.

L’objectif de ce TP est de mettre en pratique les notions Flutter étudiées pendant le cours :

- Navigation multi-pages  
- Organisation professionnelle du code  
- Widgets personnalisés  
- State management (Provider)  
- Application d’un thème visuel cohérent  
- Utilisation du pattern Atomic Design (atoms / molecules)  

Ce dépôt contient la version **TP finalisée et améliorée**, fonctionnelle sur mobile et desktop Flutter.

---

#  Fonctionnalités actuelles

##  Pages implémentées
- **Home Page** : liste des Pokémon + recherche + filtres  
- **Detail Page** : sprites, types, statistiques, favoris  
- **Settings Page** : liste des favoris + lien vers la page À propos  
- **About Page** : description du projet et de son architecture  

##  Fonctionnalités intégrées
-  Recherche dynamique par nom  
-  Filtre par type (Fire, Water, Grass…)  
-  Ajout / suppression de favoris  
-  Widgets personnalisés (molécules & atomes)  
-  Thème Pokédex (Material 3, couleurs, appbar, cards…)  
-  Build Linux fonctionnel (avec interface graphique VPS)  
-  Test unitaire minimal (`flutter test`)  

##  Données locales
Les Pokémon sont définis dans :  
`lib/constants/pokemons.dart`  
(3 Pokémon inclus par défaut — structure prête pour les 151)

---

#  Technologies utilisées

- **Flutter 3.x** (Material Design 3)
- **Dart**
- **Provider (ChangeNotifier)**  
- **Widgets custom (atoms / molecules)**   

##  Utilisation de l’Intelligence Artificielle 

Dans le cadre de ce projet, j’ai utilisé l’intelligence artificielle comme **outil d’assistance**, de la même manière qu’un développeur utiliserait une documentation, un tutoriel ou un pair programming.  
L’IA m’a aidé à :

- clarifier certaines notions Flutter vues en cours,  
- structurer proprement le projet (atomic design, organisation des fichiers),  
- améliorer la cohérence du thème et l’ergonomie de l’interface,  
- rédiger ou reformuler des commentaires et éléments de documentation.

Toute la logique du projet, les choix techniques, l’architecture, la compréhension du state management et l’intégration des fonctionnalités ont été **conçus et implémentés manuellement**.  
L’IA a servi d’assistant pédagogique, pas de générateur de projet clé en main.

---

#  Structure du projet

```bash
lib/
├── main.dart
├── constants/
│   └── pokemons.dart
├── models/
│   └── pokemon.dart
├── pages/
│   ├── HomePage.dart
│   ├── PokemonDetailPage.dart
│   ├── SettingsPage.dart
│   └── AboutPage.dart
├── states/
│   └── PokemonState.dart
├── widgets/
│   ├── atoms/
│   │   ├── PrimaryButton.dart
│   │   └── TitleMain.dart
│   └── molecules/
│       ├── PokemonCard.dart
│       └── PokemonInfo.dart
```

##  État actuel du développement

| Fonctionnalité | État |
|----------------|------|
| Base Flutter opérationnelle | ✔️ |
| Navigation multi-pages | ✔️ |
| State management complet | ✔️ |
| Recherche dynamique | ✔️ |
| Filtres par type | ✔️ |
| Favoris | ✔️ |
| Page À propos | ✔️ |
| Thème Pokédex | ✔️ |
| Tests unitaires | ✔️ |
| Liste complète des 151 Pokémon | ⏳ |
| Connexion PokéAPI | ⏳ |

---

##  Évolutions prévues

### **V2 – Pokédex Complet**
- Ajout des 151 Pokémon  
- Tri avancé (nom, ID, type)  
- Stats complémentaires  

### **V3 – Données dynamiques**
- Connexion à **PokéAPI**  
- Chargement dynamique des sprites et stats  
- Mise en cache local  

### **V4 – UI/UX Avancée**
- Animations (Hero, transitions personnalisées)  
- Mode sombre Pokédex  
- Gestion d’une équipe Pokémon  

---

##  Conclusion

Ce projet constitue une base solide pour un Pokédex complet et moderne.  
Il met en avant :

- une architecture claire et évolutive,  
- l’utilisation de Provider pour la gestion d’état,  
- un design personnalisé cohérent,  
- de bonnes pratiques Flutter (modularité, widgets custom, navigation, thème),  
- une version fonctionnelle sur plusieurs plateformes.  

Un excellent support pour évoluer vers un Pokédex complet connecté à PokéAPI.
