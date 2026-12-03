<!--
Copyright (c) 2026 Jaime Wren
SPDX-License-Identifier: MIT
-->

# Flutter vs. React Native (Expo) Reference Card

*   **Author:** Jaime Wren
*   **Status:** RFC (Unimplemented)
*   **Date:** 2026-10-25

--------------------------------------------------------------------------------

> [!NOTE]
> **Implementation Status: Unimplemented RFC**
> This document captures the synthesized concepts brief, component mappings, and architectural scope established during the `/egm-brainstorm` session. Implementation (Typst source, leaf contracts, and Makefile build targets) has not yet begun. To resume work, generate the detailed design specification, and begin implementation, execute:
> ```bash
> /egm-draft docs/designs/flutter_rn_reference_card.md
> ```

--------------------------------------------------------------------------------

## Overview

This project delivers a 2-page physical desk reference card comparing modern Flutter (Dart 3, Impeller) and modern React Native (Expo SDK 52+, React Native 0.76+ New Architecture with Fabric, TurboModules, JSI, and Hermes). Engineered for physical desk glanceability and cross-training, it resolves the cognitive friction between declarative widget composition and React-style JSX/Hooks.

The reference card compiles via Typst to a strict 2-page US-Letter layout (`8.5 x 11 inches`), maintaining compliance with the repository design system (`template.typ`), monochrome laser printer safety ($\ge 0.25\text{ in}$ hardware margins), and the $6.0\text{ pt}$ typographic legibility floor.

## Analysis

### 1. Contrarian & Architectural Evaluation (`egm-zoom-out`, `egm-design`)
- **Dual-Audience Partitioning**: Page 1 serves developers at the keyboard (Component Rosetta Stone, Layout Mechanics, Syntax Snippets); Page 2 serves tech leads and architects (Engine Runtimes, Memory Profile Dynamics, State Paradigms, Ecosystem Parity Matrix).
- **Physical Glanceability**: Segregating frameworks by page was rejected. The card implements synchronized 3-column tables (`[Concept | Flutter | React Native (Expo)]`) on both pages, allowing immediate horizontal scanning without flipping paper.
- **Vertical Height Budget**: 
  - Page 1 (~440 pt content / ~700 pt printable limit): UI Component Translation (14 rows), Layout Flexbox Alignment (8 rows), and a dedicated Core Syntax & State Card (two side-by-side 6–8 line code blocks).
  - Page 2 (~495 pt content / ~700 pt printable limit): Architecture & Engine Mechanics (4 rows), Memory & Performance Dynamics (4 rows), State Management Paradigms (4 rows), and Ecosystem Package Parity (6 rows).
  - Both pages preserve $\ge 30\%$ whitespace headroom, preventing typographic clipping.

### 2. Technical Quality & Codebase Details (`egm-codebase-details`)
- **Typst Architecture**: Reuses `src/template.typ` primitives (`#card`, `#ref-table`, `#codeblock`, `#tag`, `#kbd`). Base font size set to `6.5 pt` with `0.32em` leading, ensuring text remains readable from 50 cm.
- **Source Layout**:
  - Implementation: `src/flutter-rn/flutter-rn-card.typ`
  - Leaf documentation contract: `src/flutter-rn/README.md`
- **Build Pipeline**:
  - Targets in `Makefile`: `flutter-rn`, `flutter-rn-quick`, `watch-flutter-rn`.
  - Automated verification: Add `TWO_PAGE_CARDS` category to `make verify` ensuring strict two-page enforcement (`pages == 2`).

### 3. Comprehension & Mechanical Clarity (`egm-comprehension`)
- **Eliminating Jargon & Ambiguity**: The card explicitly defines underlying mechanisms rather than relying on buzzwords:
  - **JSI (JavaScript Interface)**: Direct C++ memory bindings between JavaScript and native host APIs, eliminating serialized JSON parsing overhead.
  - **Fabric**: Synchronous, concurrent UI rendering pipeline binding React components directly to native host views (`UIView` / `android.view.View`).
  - **Impeller**: Flutter's custom 2D vector graphics engine rendering directly to Metal/Vulkan with precompiled shaders, bypassing native host UI views.
  - **Hermes**: Meta's lightweight JavaScript engine compiling source code to optimized bytecode ahead-of-time (AOT).

### 4. Implementation Readiness & Exact Content Schema (`egm-implementation-readiness`)
- **Page 1 (The Developer Rosetta Stone)**:
  - **Component Translation Matrix (14 rows)**:
    1. Container / Box: `Container` / `SizedBox` vs. `<View>`
    2. Text / Typography: `Text` / `RichText` vs. `<Text>`
    3. Scrollable View: `SingleChildScrollView` vs. `<ScrollView>`
    4. Virtualized List: `ListView.builder` vs. `<FlatList>`
    5. Grid: `GridView.builder` vs. `<FlatList numColumns={n}>`
    6. Text Input: `TextField` / `TextFormField` vs. `<TextInput>`
    7. Touch / Pressable: `InkWell` / `GestureDetector` vs. `<Pressable>`
    8. Image: `Image.network` / `Image.asset` vs. `<Image source={{ uri }}>`
    9. Toggle / Switch: `Switch` vs. `<Switch>`
    10. Activity Spinner: `CircularProgressIndicator` vs. `<ActivityIndicator>`
    11. Modal Dialog: `showDialog` / `AlertDialog` vs. `<Modal>`
    12. Safe Area: `SafeArea` vs. `<SafeAreaView>`
    13. Divider: `Divider` vs. `<View style={styles.separator}>`
    14. Stack / Absolute: `Stack` / `Positioned` vs. `<View style={{ position: 'absolute' }}>`
  - **Layout & Flexbox Translation (8 rows)**:
    1. Flow Direction: `Row` / `Column` vs. `flexDirection: 'row' | 'column'`
    2. Primary Axis Alignment: `mainAxisAlignment` vs. `justifyContent`
    3. Cross Axis Alignment: `crossAxisAlignment` vs. `alignItems`
    4. Flex Expansion: `Expanded` / `Flexible` vs. `flex: 1`
    5. Inner Spacing: `Padding(padding: ...)` vs. `padding: 12`
    6. Outer Spacing: `SizedBox(width/height: ...)` vs. `gap: 8` / `margin: 8`
    7. Alignment: `Align` / `Center` vs. `alignSelf` / `justifyContent: 'center'`
    8. Scroll Direction: `scrollDirection: Axis.horizontal` vs. `horizontal={true}`
  - **Core Syntax & State Card (Side-by-Side 6–8 Line Code Blocks)**:
    - Flutter: `StatefulWidget` counter with `setState(() => _count++)`.
    - Expo: Functional component with `const [count, setCount] = useState(0)`.

- **Page 2 (Architecture, Memory & Ecosystem Decision Matrix)**:
  - **Runtime & Execution Mechanics (4 rows)**:
    1. Compilation & Runtime: Dart AOT Native Code vs. Hermes Bytecode + JS Runtime
    2. UI Rendering Engine: Impeller (Metal/Vulkan direct canvas) vs. Fabric (Platform Native Views)
    3. Host Interop: FFI (Foreign Function Interface) vs. JSI (C++ JavaScript Interface)
    4. Threading Model: Single-threaded event loop + Worker Isolates vs. Single JS Thread + Native UI Thread + Background Workers
  - **Memory & Lifecycle Dynamics (4 rows)**:
    1. Base Binary Footprint: $\approx 15\text{--}20\text{ MB}$ (bundles engine) vs. $\approx 5\text{--}10\text{ MB}$ (relies on OS views)
    2. Baseline RSS Memory: $\approx 35\text{--}45\text{ MB}$ engine baseline vs. $\approx 25\text{--}35\text{ MB}$ initial runtime
    3. Animation Scaling: Predictable 60/120 FPS via Impeller vs. High FPS if offloaded to Native Driver / Reanimated
    4. Heavy Workload Vulnerability: CPU heavy computation blocks isolate unless spawned vs. Heavy JS blocks UI bridge / interactions
  - **State Management Paradigms (4 rows)**:
    1. Local Component State: `setState` / `ValueNotifier` vs. `useState` / `useReducer`
    2. Scoped DI / Context: `InheritedWidget` / `Provider` vs. React Context API
    3. Reactive Global Stores: `flutter_bloc` / `riverpod` / `signals` vs. `Zustand` / `Redux Toolkit`
    4. Server Cache / Query: `flutter_query` / manual Repository vs. `TanStack Query` (React Query)
  - **Canonical Ecosystem Parity Matrix (6 rows)**:
    1. Routing: `go_router` / `auto_route` vs. `Expo Router` / `React Navigation`
    2. Key-Value Storage: `shared_preferences` vs. `react-native-mmkv`
    3. Structured Database: `drift` (SQLite) / `isar` vs. `expo-sqlite` / `WatermelonDB`
    4. HTTP Client: `dio` / `http` vs. `Axios` / `fetch`
    5. Camera & Media: `camera` / `image_picker` vs. `expo-camera` / `expo-image-picker`
    6. Sensors & Location: `geolocator` / `sensors_plus` vs. `expo-location` / `expo-sensors`

### 5. Document Structure & Symmetry (`egm-structural`)
- Consistent 3-column table geometry: `(1.1fr, 2.0fr, 2.0fr)` across all tables.
- Standard outer margins: `(x: 0.60cm, top: 0.62cm, bottom: 0.62cm)`.
- Symmetrical visual card containers with uniform header styling.

## Goals vs. Non-Goals

### In-Scope Goals
* **Strict 2-Page Budget**: Exactly 2 pages in Typst with zero overflow.
* **Modern Stack Focus**: Flutter 3.x (Impeller) vs. Expo SDK 52+ (New Architecture).
* **Synchronized 3-Column Tables**: Direct side-by-side scanning on all topics.
* **Monochrome Laser Safe**: High tonal contrast, $\ge 6.0\text{ pt}$ font size, $\ge 0.25\text{ in}$ printer-safe margins.
* **Leaf Contract & Build Automation**: `src/flutter-rn/README.md`, Makefile targets, automated 2-page verification.

### Out-of-Scope Non-Goals
* Multi-file project structure or build pipeline tutorials.
* Deprecated architectures (React Native JSON bridge, pre-Impeller Flutter).
* Web or Desktop deployment nuances (strictly mobile: iOS & Android).
* Promotional advocacy; purely objective, technical trade-offs.

## Key Decisions & Staging for Next Steps

1. **Information Architecture**: Page 1 = Developer Coding Rosetta Stone; Page 2 = Architecture, Memory & Ecosystem Matrix.
2. **Syntax Representation**: Dedicated syntax card at the bottom of Page 1 containing side-by-side 6–8 line stateful counter implementations.
3. **Verification**: Extend `make verify` to validate exact 2-page compilation (`pages == 2`) for `flutter-rn-card`.
4. **Drafting Trigger**: When ready to implement, run `/egm-draft docs/designs/flutter_rn_reference_card.md`.
