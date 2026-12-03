# Journal des versions

Les nouveautés de chaque version de Fluvial Strike, de la plus récente à la plus ancienne. Les ZIP Windows x64 sont sur la [page des releases](https://github.com/Kraran/FluvialStrike/releases).

Pour une nouvelle version, ajoute sa section en haut de ce fichier, puis reprends-la dans les notes de la release GitHub.

## 1.1.0 — La Vallée infernale (20 novembre 2026)

### Nouveautés

- Sept thèmes au choix dans Réglages › Affichage › Thème : Estuaire (par défaut), Phosphore, Mousson, Escadrille, Glacier, Néon et Carte d'état-major. Chacun habille les menus et le tableau de bord, avec sa police et ses couleurs.
- Une vraie fin au million de points : l'écran se fige, ton jet s'envole hors de l'écran, puis un grand écran « VICTOIRE ! » annoncé à la voix. Le score s'affiche « !!!!!! », comme sur la cartouche d'origine.
- Au tout premier démarrage, le jeu se met dans la langue de Windows (anglais si elle n'est pas proposée).
- Le jeu se met en pause si la manette utilisée est débranchée ou perdue.
- Ton nouveau score clignote dans le classement juste après l'avoir inscrit.
- Petits drapeaux devant chaque langue dans les réglages.

### Pour les moddeurs

- Les couleurs, les cadres et les polices des menus et du tableau de bord viennent d'un thème Godot. Un fichier `res://menu_theme.tres` ajoute un thème « Personnalisé » (voir `menu_theme.gd`).

## 1.0.1 — La Vallée infernale (13 novembre 2026)

- **Menu Aide** complet, inspiré du manuel de River Raid.
- **Musique d'ambiance** : trois morceaux au choix, réglage Off / Menus / En jeu, volume séparé, fondu au démarrage et boucle infinie.
- **Deux classements** séparés, Novice et Expert.
- Aide traduite dans toutes les langues du jeu.
- Plein écran et panoramique activés par défaut, rendu HD désactivé par défaut.
- Le curseur de la souris disparaît en vol plein écran.
- Vitesse de jeu constante à toute fréquence d'affichage (120, 144 Hz, VRR).
- Révision du code et des commentaires, corrections diverses.

## 1.0.0 — La Vallée infernale (13 novembre 2026)

### Nouveautés

- **Difficulté Novice / Expert** (Réglages → Jeu) : en Novice, les missiles suivent l'avion après le tir ; en Expert, ils partent en ligne droite, comme sur la cartouche en position A.
- Menus repensés pour la manette : navigation complète, barre d'aide aux symboles de la manette utilisée, confirmations en maintenant A, sons d'interface, onglets Archives (classement et replays).
- Intro animée avec voix, et fenêtre À propos (clic sur le titre de l'accueil).
- Grand GAME OVER animé avec voix, pour chaque pilote en mode Deux joueurs.
- Avions de réserve affichés sur le tableau de bord, avec clignotement et jingle à chaque avion gagné (un tous les 10 000 points, 9 au maximum).
- Nouveaux sons de réacteur et de tir ; explosion de l'avion et chute dans l'eau en panne sèche retravaillées.
- Scanlines nettes pendant le vol.

### Corrections

- Les tirs sont testés là où ils sont dessinés : plus de tir qui traverse un dépôt pourtant visé au centre. Les anciens replays gardent l'ancienne règle.
- Mode Deux joueurs : barre d'aide et flèches correctes quand le second pilote joue au clavier.
- Archives : onglets accessibles au clavier et à la manette, sans défilement en rafale au stick.

## 0.2.55 — Deux joueurs en local (12 novembre 2026)

- Les pilotes se relaient après chaque vie perdue. Chacun a son propre score, ses vies et sa progression. Le bilan compare les deux raids.
- Les joueurs peuvent partager le clavier, combiner clavier et manette ou utiliser deux manettes. Avec une manette connectée, elle est proposée au joueur 1. Avec deux, chaque joueur reçoit une manette. Les attributions restent modifiables.
- Chaque pilote choisit son avion avant son premier vol et le garde pour toute la partie. Celui du joueur 1 est grisé lors du choix du joueur 2.
- Revenir au menu principal pendant une partie demande confirmation, en solo comme à deux.

## 0.2.51 (12 novembre 2026)

- Le décor panoramique remplit la largeur dès l’accueil et conserve son cadrage après une relance en plein écran.
- Les chasseurs qui quittent le champ poursuivent leur mouvement jusqu’à la sortie complète. Les arrêts prévus en cours de trajectoire sont conservés.

## 0.2.48 (12 novembre 2026)

- Décor panoramique en option pour les écrans larges, avec optimisation du terrain latéral à qualité égale.
- Dépôts industriels avec le marquage **FUEL** intégré à la texture.
- Treize langues, réglages par onglets, compteur FPS et filtre CRT optionnel.
- Classement local des 15 meilleurs scores, rejeux du meilleur et du dernier raid, et avion fantôme au choix.
- Effets de destruction distincts pour les avions, les ennemis et les ponts.

## 0.2.17 (11 novembre 2026)

- Le bilan compare le score, la section atteinte et les ponts franchis aux records locaux. Sur cet écran, **A** relance un raid et **B** revient au menu.
- Le hangar propose le B1 StratoWing, le Rafale, le F-22, le Su-57 et le J-20, chacun avec son modèle 3D et son drapeau.
- Le parcours se poursuit après les neuf premiers ponts, avec un décor qui évolue par blocs de trois sections.
- Les explosions et les ennemis sont placés en stéréo selon leur position à l’écran. Le rotor des hélicoptères monte à l’approche et décroît après le passage.

## 0.1.0 — Première bêta (10 novembre 2026)

- Raid 3D de neuf ponts, avec ravitaillement et reprises en cours de parcours.
- Menus de pause et de réglages, commandes personnalisables et record local.
- Rejeu de référence accessible avec **F5**.
