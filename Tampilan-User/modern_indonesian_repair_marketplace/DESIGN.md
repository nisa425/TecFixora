---
name: Modern Indonesian Repair Marketplace
colors:
  surface: '#f8f9ff'
  surface-dim: '#ccdbf4'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e5eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d4e4fd'
  on-surface: '#0d1c2e'
  on-surface-variant: '#444651'
  inverse-surface: '#223144'
  inverse-on-surface: '#eaf1ff'
  outline: '#747683'
  outline-variant: '#c4c6d3'
  surface-tint: '#3c5aab'
  primary: '#002468'
  on-primary: '#ffffff'
  primary-container: '#163a8a'
  on-primary-container: '#8ba8ff'
  inverse-primary: '#b3c5ff'
  secondary: '#a93800'
  on-secondary: '#ffffff'
  secondary-container: '#ff6f34'
  on-secondary-container: '#5f1c00'
  tertiary: '#003116'
  on-tertiary: '#ffffff'
  tertiary-container: '#004a24'
  on-tertiary-container: '#54bf78'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dbe1ff'
  primary-fixed-dim: '#b3c5ff'
  on-primary-fixed: '#00174a'
  on-primary-fixed-variant: '#204292'
  secondary-fixed: '#ffdbcf'
  secondary-fixed-dim: '#ffb59b'
  on-secondary-fixed: '#380d00'
  on-secondary-fixed-variant: '#812900'
  tertiary-fixed: '#8df9ac'
  tertiary-fixed-dim: '#71dc92'
  on-tertiary-fixed: '#00210d'
  on-tertiary-fixed-variant: '#005229'
  background: '#f8f9ff'
  on-background: '#0d1c2e'
  surface-variant: '#d4e4fd'
typography:
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 22px
    fontWeight: '700'
    lineHeight: 28px
    letterSpacing: -0.015em
  headline-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
    letterSpacing: -0.01em
  title-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 22px
    letterSpacing: -0.005em
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 15px
    fontWeight: '400'
    lineHeight: 22px
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  label-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 18px
    letterSpacing: 0.01em
  label-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 10px
    fontWeight: '600'
    lineHeight: 14px
    letterSpacing: 0.04em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 12px
  gutter-sm: 8px
  margin: 16px
  space-xs: 4px
  space-sm: 8px
  space-md: 12px
  space-lg: 16px
  space-xl: 24px
---

## Brand & Style
The design system reflects reliability, technical precision, and modern accessibility for on-demand home electronics repair across urban Indonesia. It balances the institutional trust of certified technicians with the speed and friendliness of an everyday consumer utility.

- **Design Philosophy:** Flat modernism anchored by crisp structures, clean outline iconography, and deliberate functional color hierarchy.
- **Tone & Voice:** Professional, reassuring, straightforward, and culturally resonant. Microcopy favors everyday conversational Indonesian (*"Teknisi Sedang Menuju Lokasimu"*, *"Pesan Servis Sekarang"*).
- **Aesthetic Tenets:**
  - Utilitarian clarity over decoration.
  - Functional chromatic segregation: primary brand navy for identity and calm navigation, high-contrast action orange strictly reserved for conversion and transactional booking actions.
  - Subtly rounded geometry to soften technical barriers for non-tech-savvy homeowners.

## Colors
The palette maintains rigid behavioral semantics to guarantee legibility under bright outdoor light and quick mobile scanning.

- **Primary Identity (`#163A8A`):** Core interactive states, headers, active bottom-bar items, and verification emblems.
- **Dark Navy (`#0F2347`):** Primary typography, high-priority titles, and active modal overlays.
- **Action Orange (`#D9541A`):** Strictly restricted to primary booking buttons, final checkout triggers, and urgent status nudges. Never used for decorative accents.
- **Light Blue Accent (`#EAF1FF`):** Background fill for primary badges, inactive progress tracks, and selected chip indicators.
- **Success Tone (`#2E9E5B`) & Light Green Fill (`#E6F6EC`):** Completed repairs, verified technician tags, and guaranteed warranty seals.
- **Attention Yellow (`#F5B301`):** Star ratings and pending diagnostic alerts.
- **Danger Red (`#D64545`):** Cancellation states, technician disputes, and form validation errors.
- **Base Surfaces:** Canvas default is `#F6F8FD`. Elevated cards, sheets, and menus use absolute `#FFFFFF`. Structural borders leverage `#E3E8F1`.

## Typography
Plus Jakarta Sans provides high clarity at small scales on mobile screens (viewport base: 390x844px).

- **Headlines & Titles:** Set with tighter negative letter-spacing for compact readability on device viewports.
- **Body & Numerical Readouts:** Optimized for prices (`Rp 150.000`) and turnaround times (`Est. 45 mnt`) with proportional numerals.
- **Labels & Microcopy:** Used for category badges, technician ratings, and status pills, rendered with slight letter spacing to preserve legibility against tint-fill surfaces.

## Layout & Spacing
Optimized specifically for a 390x844px base viewport.

- **Canvas Padding:** Standard horizontal screen margins are strictly fixed at `16px` (`margin`).
- **Grid Structure:** Fluid 4-column system on mobile devices with `12px` gutters for cards, repair categories, and technician profiles.
- **Vertical Hierarchy:** Standard component spacing uses `space-md` (12px) for related form fields and `space-xl` (24px) for distinct section separations.
- **Bottom Navigation Dock:** Fixed height of 64px (exclusive of device bottom safe area) housing four equal-width slots: *Beranda*, *Pesanan*, *Chat*, and *Profil*.

## Elevation & Depth
The system strictly rejects heavy, drop-shadow skeumorphism in favor of a modern, flat-layered aesthetic.

- **Structural Outlines:** Visual boundaries are created by a crisp 1px border (`#E3E8F1`) separating components from the `#F6F8FD` background.
- **Tonal Layering:**
  - Base level: Canvas `#F6F8FD`.
  - Mid level: Surface cards, listing tiles, and inputs rendered in `#FFFFFF`.
  - Floating level: Sticky booking action bars and bottom navigation use `#FFFFFF` backed by an ultra-subtle ambient shadow: `0px -4px 16px rgba(15, 35, 71, 0.05)`.
- **Status Overlay:** Backdrop dim for bottom action sheets uses `#0F2347` at 40% opacity.

## Shapes
Geometry is standardized across container types to balance structural utility with an approachable feel:

- **Cards & Surface Modules:** Fixed at `16px` corner radius.
- **Primary & Secondary Action Buttons:** Fixed at `14px` corner radius.
- **Chips, Category Icons, & Status Tags:** Pill-shaped (`9999px`) or soft badge curves (`8px`).
- **Form Text Fields:** Fixed at `12px` corner radius.

## Components

### Buttons
- **Action CTA (Booking/Checkout):** Fixed height of `52px`, `14px` border radius. Solid `#D9541A` fill, white bold label (`14px`), no border. Pressed state: `#BA4512`. Reserved exclusively for purchase actions like *"Pesan Sekarang"* or *"Konfirmasi Jadwal"*.
- **Primary Navy:** Fixed height of `52px`, `14px` border radius. Solid `#163A8A` fill, white text. Used for account interactions, diagnostic confirmations, and filters.
- **Secondary Neutral:** Fixed height of `52px`, `14px` border radius. White background with 1px `#E3E8F1` outline, `#0F2347` text.
- **Ghost/Tertiary:** Zero container fill, `#163A8A` semi-bold label, used for *"Lihat Semua"* and inline link actions.

### Cards
- **Technician & Service Cards:** `#FFFFFF` background, `16px` radius, 1px `#E3E8F1` border, `16px` inner padding.
- **Summary Metrics:** Star rating (`#F5B301`), review count (`#6B7A90`), and verified badge (`#2E9E5B` outline icon with `#E6F6EC` badge fill) grouped along the bottom edge.

### Chips & Filters
- **Default State:** Transparent fill, 1px `#E3E8F1` border, `#6B7A90` label, `8px` vertical padding, `14px` horizontal padding.
- **Active State:** `#EAF1FF` fill, 1px `#163A8A` border, `#163A8A` label.
- **Pill Badges (Status):** Solid `#E6F6EC` with `#2E9E5B` text for *"Selesai"*; `#FFF4E5` with `#D9541A` text for *"Menunggu Teknisi"*.

### Input Fields
- **Container:** Height `48px`, border radius `12px`, `#FFFFFF` fill, 1px `#E3E8F1` border.
- **Text:** Input value `#0F2347`, placeholder `#6B7A90`.
- **Focus:** 1.5px `#163A8A` border with zero drop-shadow glow.

### Checkboxes & Radio Buttons
- **Radio Buttons:** `20px` diameter circle. Selected: `#163A8A` outer rim with centered `#163A8A` inset dot. Unselected: `#E3E8F1` outline with white fill.
- **Checkboxes:** `20px` rounded square (`4px` radius). Selected: `#163A8A` fill with white 1.5px checkmark icon.

### Bottom Navigation Bar
- **Dimensions:** Fixed height `64px`, horizontal boundary lines with 1px top border `#E3E8F1`, `#FFFFFF` fill.
- **Slots (4):**
  1. *Beranda*
  2. *Pesanan*
  3. *Chat*
  4. *Profil*
- **Item States:** Active items display `#163A8A` 2px clean outline icon with bold Indonesian label (`10px`). Inactive items display `#6B7A90` with 1.5px stroke width.

### Service Category Grid
- **Appliance Item:** 4-column cell, height `80px`. Centered container `52x52px` with `#EAF1FF` background, `14px` radius, housing 24px clean outline navy icons (e.g., AC, Kulkas, Mesin Cuci, TV), paired with a `12px` title below.