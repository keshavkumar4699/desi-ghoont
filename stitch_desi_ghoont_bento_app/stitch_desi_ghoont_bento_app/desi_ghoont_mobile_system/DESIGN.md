---
name: Desi Ghoont Mobile System
colors:
  surface: '#fef8f1'
  surface-dim: '#dfd9d2'
  surface-bright: '#fef8f1'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f9f3ec'
  surface-container: '#f3ede6'
  surface-container-high: '#ede7e0'
  surface-container-highest: '#e7e2db'
  on-surface: '#1d1b17'
  on-surface-variant: '#4f453c'
  inverse-surface: '#32302c'
  inverse-on-surface: '#f6f0e9'
  outline: '#81756b'
  outline-variant: '#d3c4b8'
  surface-tint: '#795738'
  primary: '#795738'
  on-primary: '#ffffff'
  primary-container: '#ffd1a9'
  on-primary-container: '#7a5838'
  inverse-primary: '#eabe97'
  secondary: '#386189'
  on-secondary: '#ffffff'
  secondary-container: '#a8d0fd'
  on-secondary-container: '#2f5980'
  tertiary: '#416920'
  on-tertiary: '#ffffff'
  tertiary-container: '#b9e88f'
  on-tertiary-container: '#426920'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffdcbf'
  primary-fixed-dim: '#eabe97'
  on-primary-fixed: '#2d1600'
  on-primary-fixed-variant: '#5f4022'
  secondary-fixed: '#d0e4ff'
  secondary-fixed-dim: '#a2caf8'
  on-secondary-fixed: '#001d35'
  on-secondary-fixed-variant: '#1d4970'
  tertiary-fixed: '#c1f197'
  tertiary-fixed-dim: '#a6d47e'
  on-tertiary-fixed: '#0c2000'
  on-tertiary-fixed-variant: '#2a5007'
  background: '#fef8f1'
  on-background: '#1d1b17'
  surface-variant: '#e7e2db'
typography:
  display-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '500'
    lineHeight: 24px
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-caps:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 20px
  grid-gutter: 12px
  card-inner-padding: 16px
---

## Brand & Style

This design system establishes a playful, fresh, and highly organized visual language for a modern juice bar management experience. The brand personality is "Nayi Freshness, Purana Bharosa"—combining cutting-edge modular layouts with a warm, local accessibility.

The style utilizes a **Bento Grid** philosophy, organizing complex data into digestible, tactile cards. It draws heavily from **Minimalism** and **Soft UI (Neumorphism)**, using dimensional layering and generous rounded corners to create a "squishy," inviting interface. The tone is casual and conversational, leveraging Hinglish to reduce the friction of professional management tools.

The interface should feel as refreshing as a cold glass of juice: clean, bright, and invigorating.

## Colors

The palette is built on soft, sun-drenched pastels that evoke natural ingredients. 

- **Primary (Soft Orange):** Used for primary actions, success states, and highlight cards like "Aaj ki Kamai."
- **Secondary (Muted Blue):** Used for informational modules, secondary actions, and cooling visual breaks.
- **Tertiary (Fresh Lime):** Derived from the brand logo, used for growth indicators and health-related metrics.
- **Neutral (Warm Bone):** The foundation of the UI. Instead of pure white, this warm off-white creates a softer, more organic feel that reduces eye strain.

Darker shades of the primary colors (e.g., a deep burnt orange) should be used strictly for typography to ensure AA accessibility against the pastel backgrounds.

## Typography

We use **Plus Jakarta Sans** across the entire system. Its soft, rounded terminals and modern geometric construction perfectly complement the "soft UI" aesthetic. 

Headlines use a tighter letter-spacing and heavier weights to feel "juicy" and impactful. For Hinglish phrases like "Order Aaya Hai," use `headline-md` to ensure the conversational tone carries authority. Body text maintains a medium weight (`500`) by default to ensure legibility against the pastel backgrounds, which can sometimes diminish contrast.

## Layout & Spacing

The system follows a **Fluid Bento Grid** model optimized for mobile. 

- **Grid Logic:** A 2-column or 4-column responsive grid. Elements should span either 1/2 or the full width of the screen.
- **Rhythm:** An 8px linear scale governs all spacing.
- **Bento Modules:** Cards should have varying heights (Square, Portrait, or Landscape) to create a rhythmic, masonry-like appearance. 
- **Safe Zones:** High-priority items like "Live Orders" take the top-most, full-width slot, while metrics like "Stock Status" sit in side-by-side modules below.

## Elevation & Depth

This system uses **Dimensional Layering** to create a tactile, physical feel without the clutter of traditional skeuomorphism.

1.  **Z-0 (Base):** The neutral background (#FFF9F2).
2.  **Z-1 (Standard Cards):** Uses a subtle, large-radius shadow: `0px 4px 20px rgba(0, 0, 0, 0.04)`. Cards should feel like they are resting lightly on the surface.
3.  **Z-2 (Active/Pressed):** An inner shadow effect to simulate the card being physically pressed into the surface, used for active button states or selected filter chips.
4.  **Z-3 (Floating/Popovers):** Higher contrast shadows for modals and floating action buttons: `0px 12px 32px rgba(0, 0, 0, 0.08)`.

Avoid harsh black shadows; instead, use shadows tinted with the primary orange or blue to maintain the soft, pastel atmosphere.

## Shapes

The shape language is defined by **Exaggerated Roundness**. 

Standard cards and containers use a `24px` (3xl equivalent) radius to evoke a friendly, non-industrial feel. Smaller elements like buttons and input fields use a `16px` (2xl) radius. Interactive icons and notification badges are fully pill-shaped. This consistent use of high-radius corners reinforces the "soft" brand personality and aligns with the organic nature of the product.

## Components

### Bento Cards
The core unit of the design system. Every card must have a background color from the pastel palette (Orange, Blue, or Lime) and a `24px` corner radius. Use `label-caps` for headers within the card (e.g., "STOCK STATUS").

### Action Buttons
Buttons are large and tactile. Primary buttons use the soft orange with a deep brown-orange text. They should have a "squishy" animation on tap, scaling down to 97% to provide physical feedback.

### Status Chips
Chips (e.g., "Khatam", "Taiyaar") use a high-contrast background relative to their card. Use "Stock Khatam" in a soft red-tinted chip and "Order Taiyaar" in a tertiary lime-green chip.

### Input Fields
Inputs are borderless, using a slightly darker shade of the neutral background to create a "recessed" look. Corner radius should be `16px`.

### Bottom Navigation
A floating dock-style bar with a heavy backdrop blur (Glassmorphism) and a `pill-shaped` background. Icons should be thick-stroked and rounded to match the typography.