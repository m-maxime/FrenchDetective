# Game Design Document - FrenchDetective

## 1. Vue d'ensemble (Overview)
*   **Titre** : FrenchDetective (Titre provisoire)
*   **Genre** : Enquête Narrative / Aventure
*   **Perspective** : 2D (Vue de côté ou Top-down)
*   **Moteur** : Godot 4.x
*   **Langage** : GDScript
*   **Plateforme cible** : PC (Windows/Linux/Mac)

## 2. Concept & Boucle de Jeu (Core Loop)
Le joueur incarne un détective privé en France. Le but est de résoudre des mystères en rassemblant des indices et en interrogeant des témoins.

**Boucle principale :**
1.  **Exploration** : Se déplacer dans les lieux (scènes de crime, bureaux, rues).
2.  **Investigation** : Interagir avec des objets pour trouver des indices (Evidence).
3.  **Interrogation** : Discuter avec des NPCs. Utiliser les indices trouvés pour débloquer de nouvelles options de dialogue.
4.  **Déduction** : Combiner les indices pour tirer des conclusions et faire avancer l'histoire.

## 3. Mécaniques de Gameplay

### 3.1 Déplacement & Interaction
*   Déplacement du personnage au clavier (ZQSD / Flèches) ou à la souris (Point & Click).
*   Interaction contextuelle ("E" ou Clic Gauche) avec les objets en surbrillance.

### 3.2 Système de Dialogue
*   Dialogue affiché dans une boîte de texte (bas de l'écran).
*   Choix multiples pour le joueur.
*   Le ton ou les choix peuvent influencer la volonté du témoin de coopérer.
*   **Système de "Preuve"** : Possibilité de présenter un objet de l'inventaire à un NPC pour provoquer une réaction spécifique.

### 3.3 Inventaire / Carnet de Notes
*   **Inventaire** : Objets physiques ramassés.
*   **Carnet (Journal)** : Liste des tâches, résumé des conversations, et liste des indices immatériels (témoignages).

## 4. Personnages
*   **Le Détective (Joueur)** : Cynique mais perspicace.
*   **Commissaire** : Le contact dans la police, relation amour/haine.
*   **Suspects** : Variés selon l'enquête.

## 5. Ambiance & Visuel
*   **Style** : 2D. Ambiance "Film Noir" ou "Polar français".
*   **Audio** : Jazz / Blues d'ambiance. Effets sonores pour les interactions (bruit de pas, papiers, écriture).

## 6. Structure Technique (Godot)
*   `GameManager` : Gère l'état global (progression, inventaire global).
*   `DialogueManager` : Gère le parsing et l'affichage des dialogues (peut utiliser un plugin ou un système JSON/Resource custom).
*   `InteractionSystem` : Système générique pour les objets interactifs.
