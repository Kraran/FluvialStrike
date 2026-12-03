# Fluvial Strike : guide du développeur

Version Windows 1.1.0, « La Vallée infernale ». Pour jouer à la version autonome, extraire le [ZIP Windows x64](https://github.com/Kraran/FluvialStrike/releases/latest) et ouvrir **Fluvial Strike.exe**. Pour lancer les sources avec Godot 4.7.2, double-cliquer sur `../Lancer Fluvial Strike.bat`.

Ce guide décrit les sources Godot : données du parcours, rendu, tests, export et publication. Le fonctionnement du jeu côté joueur est décrit dans le [guide du joueur](../GUIDE.md), et l’historique des versions dans le [journal des versions](../CHANGELOG.md).

## Parcours

Le raid se poursuit jusqu’à la perte des réserves ou au plafond d’un million de points. Les données couvrent les 2 000 ponts nécessaires pour inclure tout le parcours jouable avant ce plafond. Le générateur de la cartouche européenne fournit les berges, les îlots et le placement initial des cibles après les relevés Stella des neuf premiers ponts. Les mouvements des nouveaux ennemis et les collisions suivent la simulation Godot à 60 pas par seconde. Le décor se charge autour de l’avion au fil du vol. [Désassemblage annoté de la cartouche Atari 2600](https://github.com/johnidm/asm-atari-2600/blob/master/riverraid.asm)

## Modèles et décor

L’avion du joueur reprend le B-1 StratoWing de l’illustration fournie comme référence visuelle. Le modèle 3D utilise un fuselage métallique, une verrière bombée, des ailes rouges à flèche, des marquages clairs et une dérive unique. Ses proportions et ses détails sont interprétés à partir de cette vue, puis adaptés au cadrage du jeu. Les pièces sont regroupées en huit maillages par matériau.

Les chasseurs ennemis reprennent la silhouette du MiG-29 de la photo fournie, avec deux dérives, deux tuyères et un camouflage gris-vert. Leur altitude de rendu les place au-dessus de la cime des arbres.

Les hélicoptères ennemis ont un fuselage olive, une verrière arrondie, des patins et deux rotors animés. Les repères ocre sur les pales et le fuselage aident à les distinguer au-dessus de la rivière.

Les navires ennemis ont un pont détaillé, une passerelle vitrée et un sillage d’écume animé. Leur proue s’oriente dans le sens du déplacement.

Les ponts ont des culées en béton et un tablier porté par des poutres à treillis. Après l’explosion, les culées marquent l’ouverture de part et d’autre de la rivière.

Deux traînées légères se forment aux extrémités des ailes du StratoWing. Plus visibles à grande vitesse, elles s’estompent derrière l’avion pendant les virages.

Les berges gardent une identité cohérente pendant trois sections à la fois. La végétation, la teinte du sol et les petits reliefs évoluent par touches sur l’ensemble du parcours. À partir de la section 04, un seul repère peut apparaître par bloc de trois sections, avec des blocs sans repère. Le camion de lancement, la rampe et le dirigeable amarré restent des éléments de décor.

Le décor comprend trois silhouettes d’arbres, des buissons, des rochers et des hameaux avec maisons et bâtiments agricoles ou industriels. Les troncs, les houppiers, les tailles et les teintes varient. Un léger mouvement du feuillage est calculé sur le GPU. Les bâtiments sont regroupés par prototype et les arbres par espèce dans des MultiMesh découpés en secteurs.

La rivière présente des rides dans le sens du courant et des filets d’écume qui suivent le contour des berges et des îlots.

Les berges et les extrémités des îlots utilisent une carte de distance filtrée, échantillonnée sur le GPU pour les pentes, les sols humides et les hauts-fonds. Le lissage porte sur le rendu et peut s’écarter légèrement des limites de collision issues du tracé de référence. La carte du décor sert aussi au placement des bâtiments, dont les emprises sont vérifiées sur la terre ferme et à distance des routes.

## Son

Les explosions, les impacts et les éclaboussures sont placés entre les canaux gauche et droit selon leur position à l’écran. Le jet, l’hélicoptère et le navire les plus présents dans le champ ont chacun une boucle sonore. Le rotor se fait entendre à l’approche du StratoWing, atteint son niveau maximal au passage et s’estompe ensuite, même quand l’hélicoptère sort du cadre. Les alertes et la turbine du joueur restent centrées.

## Cadence de la simulation

La simulation avance à 60 pas par seconde de temps réel, quelle que soit la fréquence de l’écran : 60, 120, 144 Hz ou VRR donnent la même vitesse de jeu. Quand la cadence d’affichage est régulière (VSync ou plafond d’images), chaque image avance d’un pas identique : un pas entier à 60 Hz, un demi-pas à 120 Hz, 60/144 de pas à 144 Hz. Cette cadence est contrôlée en continu sur les temps mesurés ; si elle ne correspond pas à la fréquence annoncée par l’écran (fréquence mal détectée, VRR, GPU saturé), le temps mesuré la remplace en quelques images. La caméra, l’avion et le projectile sont interpolés entre les deux derniers états, avec au plus un pas de retard visuel. Les trajectoires des ennemis sont échantillonnées à la distance interpolée. Les rotors, les effets et l’inclinaison utilisent le temps de rendu. Le déplacement latéral affiché reconstitue la progression fractionnaire et résorbe progressivement les arrondis au relâchement. L’inclinaison suit la vitesse latérale. Cette correction visuelle peut produire un bref décalage avec la position de collision, inférieur à deux pixels natifs dans le test de changements rapides de direction.

## Vérification

Le replay de référence utilise les commandes de la fiche `../REFERENCE_GAMEPLAY.md`. Il dure 809 images. Il se termine en section 2 avec 930 points, 3 réserves, 50 847 unités de carburant et une abscisse native de 56. La suite compare aussi les images de chaque gain de score, la réponse latérale, le ravitaillement et les reprises des deux côtés du pont. Un second replay franchit dix ponts sans perte de réserve. La suite vérifie aussi des franchissements et reprises à des points de test répartis jusqu’au 2 000ᵉ pont.

Avec le binaire console de Godot, depuis ce dossier, exécuter la commande suivante. Le test renvoie un code d’erreur si une vérification échoue.

```powershell
godot --headless --path . --script res://verify.gd
```

Sur GitHub, le workflow `.github/workflows/tests.yml` lance cette suite avec Godot 4.7.2 sous Linux à chaque pull request et à chaque push sur `main`.

Les données de vol sont incluses dans `course.gd`, `course_extension.gd`, `course_profiles.gd` et `course_blocks.bin`. Ce dernier contient les intervalles de rivière encodés par profil et les cibles extraites de la cartouche européenne. Le projet se lance avec Godot Standard, sans Blender, Stella, vidéo ni ROM.

## Export Windows

Dans l’éditeur Godot 4.7.2, installer le modèle Windows x86_64 dans le gestionnaire de modèles d’export. Puis choisir **Projet → Exporter → Windows x64** et exporter **Fluvial Strike.exe** en mode release. Distribuer l’exécutable avec le fichier `Fluvial Strike.pck`, le guide de lancement et les avis de licence fournis dans le ZIP de livraison.

### Release automatique

Le workflow `.github/workflows/release.yml` construit le ZIP sur GitHub. Pour publier une version :

1. Changer le numéro de version depuis la racine du dépôt avec `godot --headless --path Prototype --script res://version.gd -- 1.2.0`. Le script le recopie depuis `project.godot` dans `export_presets.cfg`, ce guide, `../distribution/LISEZ-MOI.txt` et le site `../docs/index.html`. Réécrire ensuite à la main les sections « Nouveautés » du LISEZ-MOI et du site, ajouter la section de la version en haut de `../CHANGELOG.md`, puis vérifier avec `-- --check`. Les tests de chaque pull request font la même vérification.
2. Pousser le tag de la version, par exemple `git tag v1.2.0` puis `git push origin v1.2.0`.
3. Le workflow lance les tests, vérifie que les numéros de version correspondent au tag, exporte le jeu, assemble `Fluvial-Strike-1.2.0-win64.zip` (exécutable, `.pck`, `LISEZ-MOI.txt`, `LICENCES-GODOT.txt` et licences des polices) et son `.sha256`, puis les joint à la release du tag. Si elle n’existe pas encore, elle est créée en brouillon.
4. Reprendre la section du `CHANGELOG.md` dans les notes du brouillon, puis le publier.

Le workflow se relance à la main depuis l’onglet **Actions** avec le tag. Une pull request qui modifie le workflow, `distribution/` ou `export_presets.cfg` déclenche une construction à blanc : le ZIP est disponible dans les artefacts du run, sans publication.

Pour un ZIP construit à la main, le workflow `.github/workflows/release-checksums.yml` calcule le SHA-256 de chaque `.zip` joint à la publication de la release. Si le ZIP est ajouté après la publication, relancer ce workflow depuis l’onglet **Actions** avec le tag de la release.
