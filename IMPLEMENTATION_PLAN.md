# Implementation Plan — RainWater Calculator

## 1. Goal
Build **RainWater Calculator**, an offline-first Flutter mobile and web application that helps homeowners, gardeners, and small-property planners estimate roof rainwater harvesting potential, size storage tanks, track saved calculations locally, and review practical harvesting guidance.

**Done looks like:** Opening the app lands on a clean Material 3 dashboard showing the latest harvest summary and quick actions, with working navigation to a live rainwater & tank-sizing calculator, a persistent offline calculation history, and a practical harvesting guide—supporting both light and dark themes.

---

## 2. Screens & Bottom Navigation

### Bottom Navigation (`NavigationBar` in `lib/app.dart`)
1. **Home** (`Icons.home_outlined` / `Icons.home`) — `DashboardScreen`
2. **Calculate** (`Icons.calculate_outlined` / `Icons.calculate`) — `CalculatorScreen`
3. **History** (`Icons.history_outlined` / `Icons.history`) — `HistoryScreen`
4. **Guide** (`Icons.menu_book_outlined` / `Icons.menu_book`) — `GuideScreen`

### Screen Summaries (One Line Each)
- **Home (`DashboardScreen`)**: Displays a hero planner card, latest saved harvest metrics, quick preset triggers, and a theme-mode toggle.
- **Calculate (`CalculatorScreen`)**: Interactive form for roof area, annual/monthly rainfall, roof material runoff coefficient, and household/garden demand with live volume & recommended tank size output and a "Save" action.
- **History (`HistoryScreen`)**: Offline list of saved calculations with detail inspection, comparison/reload into calculator, and swipe/button delete with undo.
- **Guide (`GuideScreen`)**: Categorized, searchable/expandable reference cards covering roof runoff coefficients, first-flush diverters, filtration, and tank maintenance.

---

## 3. Data Model & Offline-First Persistence

### Models (`lib/models/`)
- `RoofMaterial` (enum / metadata): Metal (`0.90`), Tile/Clay (`0.80`), Concrete (`0.75`), Asphalt Shingle (`0.85`), Green Roof (`0.40`).
- `RainwaterCalculation`:
  - `id` (`String`, timestamp/UUID)
  - `label` (`String`, e.g., "Main House Roof")
  - `roofAreaSqM` (`double`)
  - `annualRainfallMm` (`double`)
  - `roofMaterial` (`RoofMaterial`)
  - `collectionEfficiency` (`double`, default `0.85` for gutter/first-flush loss)
  - `dailyDemandLiters` (`double`)
  - `estimatedAnnualLiters` (`double`)
  - `recommendedTankLiters` (`double`)
  - `createdAt` (`DateTime`)
  - `toJson()` / `fromJson()` for local serialization.

### Persistence (`lib/services/` & `lib/providers/`)
- **Storage engine:** `shared_preferences` (`^2.5.3`, already in `pubspec.yaml`), storing JSON-encoded lists of `RainwaterCalculation` under key `rainwater_calculations_v1` and user preferences (theme mode, unit preference L/gal) under `rainwater_prefs_v1`.
- **State management:** `ChangeNotifier` (`CalculationProvider`) wrapping `StorageService` so all screens react immediately without external state packages, remaining 100% offline.

---

## 4. Theme & `lib/` Folder Structure

### Theme (`lib/theme/app_theme.dart`)
- **Material 3** (`useMaterial3: true`) seeded from `Color(0xFF177B86)` (teal-cyan water palette).
- **Light theme:** `#F5F9F8` scaffold background, rounded `20px` flat cards.
- **Dark theme:** `#101718` scaffold background, rounded `20px` flat cards.
- User-selectable `ThemeMode` (`system`, `light`, `dark`) persisted locally.

### Folder Structure (`Source-Code/lib/`)
```text
lib/
  main.dart                          # App entry point & StorageService initialization
  app.dart                           # Root MaterialApp, ThemeMode state, 4-tab NavigationBar
  core/
    constants.dart                   # Default coefficients, tank size tiers, storage keys
  models/
    roof_material.dart               # RoofMaterial enum, labels, runoff coefficients
    rainwater_calculation.dart       # Immutable calculation model + JSON serialization
  services/
    calculation_engine.dart          # Pure Dart formulas (annual yield, monthly est., tank sizing)
    storage_service.dart             # SharedPreferences wrapper for calculations & preferences
  providers/
    calculation_provider.dart        # ChangeNotifier managing saved items, active draft, themeMode
  theme/
    app_theme.dart                   # Material 3 light & dark ThemeData
  utils/
    formatters.dart                  # Number, volume (L / m³), and date formatting helpers
  widgets/
    metric_card.dart                 # Reusable stat/metric card widget
    roof_material_selector.dart      # Chip/dropdown selector for roof surface types
  screens/
    dashboard_screen.dart            # Home overview, latest summary, quick actions, theme toggle
    calculator_screen.dart           # Interactive inputs, live results, save to history
    history_screen.dart              # Saved calculations list, detail modal, delete/clear
    guide_screen.dart                # Offline harvesting & maintenance reference cards
```

---

## 5. Milestones (M1 – M6)

| Milestone | Scope & Deliverables | Screenshot | Verification |
| :--- | :--- | :--- | :--- |
| **M1: Domain Models, Formulas & Storage** | Implement `RoofMaterial`, `RainwaterCalculation`, `CalculationEngine`, `StorageService`, and unit tests for formulas & JSON round-trip. | *(No UI change; baseline `01-app-shell.png` exists)* | `flutter analyze`, `flutter test` |
| **M2: App State & Theme Switching** | Add `CalculationProvider`, wire `main.dart` / `app.dart`, and support persisted light/dark/system `ThemeMode` toggle. | `assets/screenshots/02-theme-state.png` | `flutter analyze`, `flutter test` |
| **M3: Interactive Calculator Screen** | Build `CalculatorScreen` with validated inputs (roof area, rainfall, material, efficiency, demand), live yield & tank recommendation cards, and Save action. | `assets/screenshots/03-calculator.png` | `flutter analyze`, `flutter test` |
| **M4: Offline History Screen** | Build `HistoryScreen` with saved calculation cards, detail bottom sheet, "Load into Calculator" action, and delete with confirmation/undo. | `assets/screenshots/04-history.png` | `flutter analyze`, `flutter test` |
| **M5: Dashboard Summary & Presets** | Upgrade `DashboardScreen` with latest saved calculation summary, quick-start presets (Small Shed, Family Home, Garden), and navigation shortcuts. | `assets/screenshots/05-dashboard.png` | `flutter analyze`, `flutter test` |
| **M6: Harvesting Guide & Polish** | Build `GuideScreen` with expandable/filterable harvesting tips, runoff coefficient reference table, widget tests for all 4 tabs, and dark-mode screenshot check. | `assets/screenshots/06-guide.png` | `flutter analyze`, `flutter test` |

---

## 6. Verification Plan (Every Milestone)
1. Run `flutter analyze` inside `Source-Code/` — must report **0 errors**.
2. Run `flutter test` inside `Source-Code/` — all unit and widget tests must **pass**.
3. Run `flutter run -d chrome --web-port=8080`, verify the UI visually, and capture the milestone screenshot to `assets/screenshots/NN-short-name.png`.

---

## 7. Risks & Open Questions
- **Missing local CLI tools in current environment:** During Step 1 audit, `flutter`, `python`, and `adb` were not available on `PATH` (and `python.exe` hit a WindowsApps stub). `flutter` must be on `PATH` before executing Step 4 verification and release builds (`apk` / `aab`), and Android SDK/emulator or a connected device is needed if testing on Android hardware.
- **Unresolved merge conflicts in `setup/`:** `setup/AGENTS.md` and `setup/COMMIT_COMMAND.md` contain unresolved merge conflict markers from an earlier commit and should be cleaned up before automated `/commit` runs.
- **Unit system:** Plan assumes metric inputs ($\text{m}^2$, $\text{mm}$, Liters) by default; imperial conversion ($\text{ft}^2$, inches, gallons) can be added as a toggle if desired.
