<!-- claude-projects-attribution: {"github_login":"Alexis-IMBERT"} -->
_Requested by **Alexis** · [project thread](https://claude.ai/code/project/chan_01EhvwBbVTWfecgBvsMduYx4?thread=cmsg_01EhvwBbVTWfecgBvsMduYx46rua94iD69EK8spc3FZUoB)_

Closes #680.

## Problème

Sur les affiches, la marque « vu » occupait la rangée du haut, à côté de l'icône du type, et le bouton watchlist (Découvrir) était en bas à droite.

## Correctif

Un seul fichier : `lib/core/widgets/media_poster_card.dart`.

- **Marque « vu » en bas à droite** de l'image, plus petite : 16 dp (14 dp en `compact`) au lieu de 20 / 16.
  - Vu : disque blanc, `check_rounded` sombre, ombre légère pour rester lisible sur une affiche claire.
  - En cours : disque sombre à bord blanc 1,5 dp et `more_horiz_rounded` blanc, donc distinct de « vu ».
- **Légende** sur l'image : elle s'arrête avant la marque au lieu de réserver la place du bouton.
- **Bouton watchlist** (`action`) en **haut à droite**, zone tactile de 48 dp conservée.
- **Note** (point ouvert de l'issue) : elle reste dans la rangée du haut, juste avant le bouton watchlist, et rétrécit via le `FittedBox` existant. La réserve de 48 dp ne s'applique qu'aux affiches détaillées (≥ 92 dp), seules à afficher la note. Sans `action`, rien ne change. **À trancher par Alexis** si une autre place est préférée (facile à changer).
- Cœur « aimé » en bas à gauche inchangé : les deux coins du bas sont occupés sans chevauchement.
- Sémantique (« Vu » / « En cours ») inchangée. Tout est en `*Directional`, donc inversé en RTL.

## Captures avant / après

Thème clair (paper) puis sombre (ink). De gauche à droite : 150 dp vu, en cours, vu + watchlist ; 110 dp (Découvrir, 3 colonnes) vu + watchlist ; aimé sans légende ; 90 et 76 dp avec watchlist ; vignettes `compact` 56 dp.

![avant/après clair](https://raw.githubusercontent.com/Alexis-IMBERT/MediaVore/captures/680-poster-badges/avant-apres-paper.png)
![avant/après sombre](https://raw.githubusercontent.com/Alexis-IMBERT/MediaVore/captures/680-poster-badges/avant-apres-ink.png)

Captures rendues en test widget (vraies polices de l'app, affiches de démonstration), pas sur appareil.

## Tests

`test/core/widgets/media_poster_card_test.dart` :
- marque vue et en cours dans le coin bas-fin, 16 dp (14 dp compact), icônes différentes ;
- bouton : coin haut droit de l'image, aussi avec `captionBelow`, ≥ 48 dp, taps séparés ;
- aucun chevauchement marque / note / bouton / légende à 92, 120 et 160 dp ; cœur et marque sans chevauchement ;
- RTL : marque en bas à gauche ; mode sélection : pas de marque ;
- affiche de 60 dp avec bouton, type et note : aucune exception (`tap_targets_test.dart` inchangé).

`flutter analyze` : aucune nouvelle info. `dart format` : propre. `check_unused_l10n` : OK. `TZ=UTC flutter test` : 2851 réussis, 2 ignorés, 0 échec.

Implémentation opencode (deepseek-v4-flash), relecture gpt-oss-120b, vérification Claude.

## Dépendances

- Dépend de : aucune
- Bloque : aucune
- Lié à : #609 (même widget)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_019mrqBq6JTFHtiyDNWmQcmp
