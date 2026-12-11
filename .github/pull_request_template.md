## Issue liée

<!-- Remplace #000 par le numéro de l'Issue correspondante (fermeture automatique au merge) -->
Closes #000

## Résumé des changements

- **Type de changement :** `feat` / `fix` / `refactor` / `docs` / `chore`
- **Branche cible :** `develop` (ou `main` uniquement depuis `develop` une fois validée)
- **Description :** Explique brièvement ce qui a été fait et pourquoi.

---

## Vérifications obligatoires (AGENTS.md)

### 1. Sécurité et dépôt
- [ ] Aucun secret, jeton, mot de passe, clé d'API ou `APP_SECRET` en dur dans le `diff`.
- [ ] Aucun fichier temporaire ou script de diagnostic laissé dans le dépôt.
- [ ] Nommage de la branche conforme (`feat/...`, `fix/...`, `hotfix/...`, `refactor/...`, `docs/...`, `chore/...`) et commits conformes à *Conventional Commits*.
- [ ] Flux respecté : aucun commit direct sur `main` ; fusion vers `main` uniquement depuis `develop`.

### 2. Architecture et conventions de code
- [ ] Zéro code spaghetti : fonctions courtes à responsabilité unique, logique métier et accès base de données isolés des contrôleurs et composants UI.
- [ ] Composants modulaires et réutilisables.
- [ ] **Si Symfony :** séparation stricte `.html.twig` / `.css` (ou `.scss`) / `.js` (zéro `<style>`, `<script>`, `style=` ou `onclick=` inline) + Bootstrap en priorité et BEM (`bloc__element--modificateur`) pour toute classe personnalisée.
- [ ] **Si Next.js (`src/app`) :** JavaScript pur (`.js` / `.jsx`), styles personnalisés **uniquement** dans des fichiers `.module.css` avec convention BEM + Bootstrap en priorité, accès données isolé via Prisma.

### 3. Qualité, linters et tests (tout doit être au vert)
- [ ] **Stack PHP / Symfony :** Intelephense sans erreur, `PHP-CS-Fixer` validé, `PHPStan` au vert, `PHPUnit` (unitaires + intégration) au vert.
- [ ] **Stack JS / Next.js :** `ESLint` (`eslint-config-next`) au vert, tests unitaires et tests d'intégration au vert.
- [ ] Test de régression ajouté (obligatoire pour tout `fix`).
- [ ] Le résultat fonctionnel attendu décrit dans l'Issue est intégralement atteint.