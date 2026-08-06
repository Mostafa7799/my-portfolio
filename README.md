# Mostafa Mahmoud Portfolio (Flutter Web)

A production-ready, bilingual (English + Arabic), responsive personal portfolio website for a Mid-Level Flutter Developer.

## Folder/File Tree

```text
my-portfolio/
├── analysis_options.yaml
├── assets/
│   └── cv/
│       └── Mostafa_Mahmoud_Flutter_Developer.pdf
├── lib/
│   ├── app.dart
│   ├── main.dart
│   ├── data/
│   │   └── portfolio_data.dart
│   ├── l10n/
│   │   └── app_localizations.dart
│   ├── models/
│   │   └── portfolio_models.dart
│   ├── state/
│   │   └── app_settings_controller.dart
│   ├── ui/
│   │   ├── portfolio_page.dart
│   │   ├── theme/
│   │   │   └── app_theme.dart          # design system (colors, typography)
│   │   ├── sections/
│   │   │   ├── about_section.dart
│   │   │   ├── contact_section.dart
│   │   │   ├── experience_section.dart
│   │   │   ├── footer_section.dart
│   │   │   ├── hero_section.dart
│   │   │   ├── projects_section.dart
│   │   │   └── skills_section.dart
│   │   └── widgets/
│   │       ├── animated_reveal.dart    # reveal-on-scroll
│   │       ├── portfolio_navbar.dart
│   │       ├── section_title.dart
│   │       └── section_wrapper.dart
│   └── utils/
│       ├── cv_actions.dart
│       ├── cv_actions_stub.dart
│       ├── cv_actions_web.dart
│       └── link_utils.dart
├── pubspec.yaml
├── test/
│   └── app_smoke_test.dart
└── web/
    └── index.html
```

## Features

- Single-page smooth scrolling layout with a frosted-glass sticky navbar
- Centralised design system (`lib/ui/theme/app_theme.dart`) with a refined
  teal→cyan brand palette, violet/amber accents, and Poppins + Inter typography
  (via `google_fonts`)
- EN/AR language toggle with persisted selection (`SharedPreferences`)
- Full RTL support when Arabic is selected
- Light/Dark theme toggle with persistence
- Animated hero: availability badge, gradient headline, gradient-ringed avatar
- Reveal-on-scroll animations for every section
- Projects:
  - Filter tabs — **All / Published / Open Source** with live counts
  - Published apps show live App Store / Play Store artwork (iTunes API)
  - Open-source projects link to GitHub source
  - 3-column responsive grid (1 col on mobile)
- About section with animated count-up statistics
- Contact form with validation
- SEO-ready `web/index.html`: Open Graph + Twitter cards, theme-color,
  PWA manifest, and a boot loader shown until the first frame
- CV support on Web (view in new tab / download)

## Dependencies

- `google_fonts`: Poppins (display) + Inter (body) typography
- `http`: fetch App Store artwork from the iTunes Lookup API
- `shared_preferences`: persist language/theme toggle
- `url_launcher`: open social/project links
- `flutter_localizations`: localization support and RTL behavior

## Adding / Editing Projects

All content lives in `lib/data/portfolio_data.dart`. A project is a
`ProjectItem` with an optional `category` (`ProjectCategory.published` — the
default — or `ProjectCategory.openSource`) and an optional `year`. Supply any
of `appStoreUrl`, `playStoreUrl`, `githubUrl`, or `demoUrl` to render the
matching action button. Published apps with an `appStoreUrl` automatically
display their store icon; others fall back to a branded placeholder.

To use a real profile photo in the hero, drop `assets/images/profile.jpg`,
declare the folder under `flutter:assets` in `pubspec.yaml`, and follow the
comment in `lib/ui/sections/hero_section.dart`.

## Create / Run / Build Commands

### 1) Create project (if starting from scratch)

```bash
flutter create my-portfolio
cd my-portfolio
```

### 2) Run locally (web)

```bash
flutter pub get
flutter run -d chrome
```

### 3) Build web release

```bash
flutter build web --release
```

## CV Asset Configuration (`pubspec.yaml`)

```yaml
flutter:
  assets:
    - assets/cv/Mostafa_Mahmoud_Flutter_Developer.pdf
```

## Localization Content

Localization is centralized in:
- `lib/l10n/app_localizations.dart` (all visible text keys and EN/AR values)

Editable portfolio content is in:
- `lib/data/portfolio_data.dart` (skills, projects, experience, social links)

## Free Deployment Instructions

### A) GitHub Pages (Main)

1. Build web release:
   ```bash
   flutter build web --release --base-href /my-portfolio/
   ```
2. Copy `build/web` output to `gh-pages` branch (or use GitHub Action).
3. In GitHub repo settings:
   - Pages → Source: `gh-pages` branch root.
4. Open deployed URL:
   - `https://<username>.github.io/my-portfolio/`

### B) Netlify (Alternative)

1. Build:
   ```bash
   flutter build web --release
   ```
2. Drag-and-drop `build/web` into Netlify Deploys,
   or connect repo and set publish dir to `build/web`.
3. Add redirects file if needed for SPA routing.

### C) Vercel (Alternative)

1. Build:
   ```bash
   flutter build web --release
   ```
2. Import project in Vercel.
3. Set output directory to `build/web`.
4. Deploy.

## Ensure CV View/Download Works After Deployment

- Keep CV file at: `assets/cv/Mostafa_Mahmoud_Flutter_Developer.pdf`
- Keep this in `pubspec.yaml` assets.
- CV is served in web build from:
  `assets/assets/cv/Mostafa_Mahmoud_Flutter_Developer.pdf`
- Validate after deploy by clicking both:
  - **View CV** (opens new tab)
  - **Download CV** (downloads PDF)

## Notes

Replace placeholder links/content in `lib/data/portfolio_data.dart` with your real data.
