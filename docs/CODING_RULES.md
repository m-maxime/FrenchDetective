# Règles de Codage - FrenchDetective

Ce document définit les standards de codage pour le projet "FrenchDetective" utilisant Godot et GDScript.

## 1. Style de Code

Nous utilisons le style **CamelCase** pour l'ensemble du code, s'éloignant du style standard GDScript (snake_case).

### Nommage
- **Classes / Nœuds** : `PascalCase` (ex: `PlayerController`, `EvidenceManager`)
- **Fonctions** : `camelCase` (ex: `onTimerTimeout`, `calculateDamage`)
- **Variables / Propriétés** : `camelCase` (ex: `currentHealth`, `isInteracting`)
- **Signaux** : `camelCase` (ex: `interactionStarted`, `evidenceFound`)
- **Constantes** : `SCREAMING_SNAKE_CASE` (ex: `MAX_SPEED`, `DEFAULT_COLOR`) - *Exception pour la lisibilité des constantes*
- **Variables privées** : Préfixées par un underscore `_` suivi de `camelCase` (ex: `_internalState`)

### Structure des Fichiers
Chaque script doit suivre cet ordre :
1.  `extends`
2.  `class_name` (si applicable)
3.  Commentaires de documentation (docstrings)
4.  Signaux
5.  Enums
6.  Constantes
7.  Variables exportées (`@export`)
8.  Variables publiques
9.  Variables privées
10. Variables `onready` (`@onready`)
11. Méthodes virtuelles (`_init`, `_ready`, `_process`)
12. Méthodes publiques
13. Méthodes privées
14. Callbacks de signaux (`_on...`)

## 2. Documentation (OBLIGATOIRE)

La documentation est **systématique** et **obligatoire** pour tous les éléments du code.

### Règles
1.  **Classes** : Description du rôle de la classe.
2.  **Membres (Variables)** : Description de l'utilité de la variable.
3.  **Fonctions** : Description de ce que fait la fonction.
4.  **Paramètres** : Description de chaque paramètre.
5.  **Retours** : Description de la valeur de retour (si non void).

### Format
Utiliser le format de documentation GDScript (`##`).

```gdscript
## Gère la santé et les dégâts du joueur.
class_name HealthComponent extends Node

## La santé actuelle du joueur.
var currentHealth: int

## Applique des dégâts au joueur.
##
## @param amount: La quantité de dégâts à infliger.
func takeDamage(amount: int) -> void:
    currentHealth -= amount
```

### Exceptions
- **Overrides** : Ne PAS répéter la documentation pour les méthodes redéfinies (overrides) comme `_ready`, `_process`, ou les méthodes héritées, sauf si le comportement change drastiquement de manière inattendue.

## 3. Typage
- Utiliser le **typage statique** autant que possible.
  ```gdscript
  var health: int = 100
  func takeDamage(amount: int) -> void:
      health -= amount
  ```
- Utiliser `:=` pour l'inférence de type quand c'est évident.

## 4. Organisation du Projet

### Arborescence
```text
res://
├── assets/         # Sprites, Audio, Fonts
│   ├── sprites/
│   ├── audio/
│   └── fonts/
├── src/            # Scripts et Scènes
│   ├── characters/
│   ├── levels/
│   ├── ui/
│   ├── systems/    # Managers globaux (Dialogue, Inventory)
│   └── items/
├── docs/           # Documentation
└── tests/          # Tests unitaires
```

### Scènes et Scripts
- Une scène et son script associé doivent porter le même nom (ex: `Player.tscn` et `Player.gd`).
- Préférer la composition (nœuds enfants ajoutant des fonctionnalités) à l'héritage profond.

## 5. Bonnes Pratiques
- **Signaux** : Utiliser des signaux pour découpler les systèmes (ex: l'UI écoute le joueur, le joueur ne modifie pas l'UI directement).
- **Chemins** : Éviter les chemins absolus codés en dur.
- **Process** : Éviter de surcharger `_process` si ce n'est pas nécessaire. Utiliser des timers ou des signaux.

## 5. Git & Versioning
- Pas de fichiers binaires volumineux (>100Mo) sans LFS.
- Messages de commit clairs : `type(scope): description` (ex: `feat(dialogue): ajout du support des choix multiples`).
