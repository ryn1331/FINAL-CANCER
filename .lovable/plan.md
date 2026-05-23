## Audit Accessibilité + UX — Refactor agressif

Focus exclusif sur a11y/UX (sécurité, perf, backend traités plus tard sur ta demande).

### Phase 1 — Fondations a11y globales
- **HTML sémantique & landmarks** : `<main>`, `<nav>`, `<header>`, `<aside>` sur `AppLayout`, headings hiérarchiques (un seul H1/page, pas de saut H2→H4).
- **Skip-to-content link** (visible au focus clavier) en haut de chaque page.
- **Lang & direction** : `<html lang="fr">` dans `index.html`, méta viewport, méta description par page.
- **Focus visible** : ring custom haute visibilité (3px, contraste AAA) sur tous les éléments interactifs — surcharge globale dans `index.css`.
- **Reduced motion** : `@media (prefers-reduced-motion)` désactive animations Framer/CSS.
- **Contraste WCAG AAA** : audit des tokens `--muted-foreground`, `--border`, badges de statut. Réajustement HSL si < 7:1 sur texte normal, < 4.5:1 sur large.

### Phase 2 — Formulaires (saisie cas, patient, login)
Le formulaire de saisie de cas est le plus critique (8 onglets).
- **Labels explicites** : chaque `<Input>`/`<Select>` lié à un `<Label htmlFor>`. Suppression des placeholders comme seul label.
- **`aria-required`, `aria-invalid`, `aria-describedby`** pour erreurs Zod.
- **Messages d'erreur** annoncés via `role="alert"` + `aria-live="polite"`.
- **Groupes de champs** : `<fieldset>` + `<legend>` pour radios (sexe, statut vital, etc.).
- **Navigation clavier inter-onglets** : flèches gauche/droite, Home/End, focus management.
- **Autocomplete** attributes (`name`, `email`, `tel`, `bday`) sur les bons champs.

### Phase 3 — Tables, listes, dialogs
- **`CaseList`, `Admin`, `DataAccessRequests`** : `<table>` natif avec `<caption>`, `scope="col"`, tri annoncé via `aria-sort`.
- **Pagination** : `<nav aria-label="Pagination">`, état courant via `aria-current="page"`.
- **Dialogs / modales** : focus trap vérifié (shadcn fournit, mais `aria-labelledby`/`aria-describedby` à brancher).
- **Toasts** : `role="status"` pour succès, `role="alert"` pour erreurs.
- **Cartes Leaflet** : alternative texte (résumé tabulaire des données affichées) pour utilisateurs non-voyants.

### Phase 4 — UX premium médical
- **Hiérarchie visuelle** : standardisation des titres de page (composant `<PageHeader>` avec breadcrumb, titre, sous-titre, actions).
- **États vides** : illustrations + CTA clair sur listes vides (au lieu de "Aucun résultat").
- **États de chargement** : skeletons cohérents (composant `<TableSkeleton>`, `<CardSkeleton>`) au lieu de spinners centrés.
- **Feedback actions** : confirmation destructive systématique (suppression patient/cas) via `AlertDialog`, undo toast pour actions réversibles.
- **Densité d'information** : padding/spacing harmonisés (rythme 4/8/16/24/32), tailles typographiques cohérentes (échelle modulaire).
- **Statuts visuels** : badges avec icône + texte + couleur (jamais couleur seule — daltonisme).
- **Responsive 768px-1100px** : la viewport actuelle est 1100px et certaines pages débordent. Audit Cartography, Statistics, NewCase.

### Phase 5 — Navigation
- **Sidebar AppLayout** : refonte avec sections groupées par domaine (Dossiers / Analyse / Administration), icônes + libellés, indicateur visuel de page active (pas seulement couleur).
- **Breadcrumbs** sur pages profondes (PatientTimeline, NewCase édition).
- **Mobile** : drawer accessible (touch target 44×44 min), menu hamburger avec `aria-expanded`.

### Phase 6 — Validation finale
- Audit Lighthouse a11y (objectif 100).
- Test navigation 100% clavier sur les 3 parcours critiques : login → création cas → validation.
- Test lecteur d'écran (VoiceOver/NVDA simulation via aria tree).

---

### Approche d'exécution
Je vais traiter **phase par phase**, en commençant par la Phase 1 (fondations globales — impact maximal, faible risque de régression). Après chaque phase je te montre ce qui a changé et tu valides avant la suivante.

**Risques refactor agressif** :
- Changement de structure HTML peut casser des sélecteurs CSS spécifiques → je teste après chaque page.
- Nouveau composant `<PageHeader>` impose une migration de toutes les pages → fait progressivement.
- Réajustement contrastes peut modifier l'apparence → je documente chaque changement de token.

Je commence par la Phase 1 dès que tu valides ce plan ?