---
name: Giannis Bakery
description: A warm, modern neighborhood bakery showcasing artisanal pastries and bespoke orders.
colors:
  primary: "#F9C4D2"
  secondary: "#FDEEF3"
  accent: "#E8A0B4"
  surface: "#FFF7F9"
  ink: "#1A1A1A"
  ink-soft: "#4A4A4A"
typography:
  display:
    fontFamily: "'Playfair Display', serif"
  body:
    fontFamily: "'DM Sans', sans-serif"
  label:
    fontFamily: "'Dancing Script', cursive"
rounded:
  md: "4px"
  lg: "16px"
  xl: "24px"
  full: "9999px"
spacing:
  sm: "4px"
  md: "8px"
  lg: "16px"
  xl: "24px"
components:
  whatsapp-button:
    backgroundColor: "#25D366"
    textColor: "#ffffff"
    rounded: "{rounded.full}"
    padding: "16px 32px"
---

# Design System: Giannis Bakery

## Overview

**Creative North Star: "The Playful Local Patisserie"**

The design language of Giannis Bakery is warm, inviting, and nostalgic. It balances a friendly, approachable neighborhood vibe with a playful, retro aesthetic inspired by its cat namesake. The interface should feel handcrafted and tactile, prioritizing the visual presentation of the pastries while seamlessly guiding users to ordering platforms.

**Key Characteristics:**
- Warm, retro-inspired color palette with playful accents.
- Organic, slightly irregular shapes suggesting handcrafted quality.
- High-contrast, playful typography that remains highly readable.
- "Playful offset" shadows that add a tactile, retro depth.

## Colors

The color palette is warm, nostalgic, and playful, featuring a mix of vintage-inspired muted earth tones accented by vibrant, contrasting pops of color.

### Primary
- **Warm Crust** (#F9C4D2): The grounding color for typography and primary structural elements.

### Secondary
- **Flour Dust** (#FDEEF3): Used for backgrounds of sections to separate content gently.

### Accent
- **Coral Pop** (#E8A0B4): Vibrant accents used for hover states and borders to draw attention and encourage conversion.

### Neutral
- **Creamy Beige** (#FFF7F9): Warm, off-white background that makes the pastry photography pop without feeling stark or clinical.
- **Deep Ink** (#1A1A1A): Used for primary text to ensure readability.
- **Soft Ink** (#4A4A4A): Used for secondary text.

### Named Rules
**The Appetizing Restraint Rule.** Vibrant accent colors are reserved exclusively for primary calls to action (ordering links) and key brand moments. Backgrounds must remain warm neutrals to let the food photography be the true hero.

## Typography

**Display Font:** Playfair Display, serif
**Body Font:** DM Sans, sans-serif
**Label/Script Font:** Dancing Script, cursive

**Character:** High-contrast and characterful. Display typography should feel bespoke and slightly retro, while body copy remains utilitarian and accessible for mobile scanning.

### Hierarchy
- **Display**: Reserved for the brand name and primary section headers. (e.g. Hero Section)
- **Headline**: Used for pastry categories and important callouts.
- **Title**: Used for individual item names.
- **Body**: Used for descriptions and secondary information.
- **Label/Script**: Used for playful accents, decorative text, and highlighting special notes.

## Layout

The layout must be unapologetically mobile-first, reflecting the operating context of quick browsing before ordering. It should feature a single-column flow on mobile, expanding to a relaxed, slightly asymmetrical grid on desktop that feels less rigid than a standard corporate site.

## Elevation & Depth

**Playful Offset Shadows**

Depth is not realistic; it is illustrative and retro. Elements that require elevation (like buttons or featured product cards) use harsh, offset shadows (solid color drops) rather than soft, diffuse blurs.

### Named Rules
**The Solid Drop Rule.** Shadows are never blurry. They are solid, offset shapes, reinforcing the playful, graphic nature of the brand.

## Shapes

Forms should avoid being perfectly rigid rectangles. Corners should have a generous radius (e.g. rounded-2xl or rounded-3xl), and where appropriate, subtle organic irregularities (like a slight wave or hand-drawn feel) can be introduced to structural elements to reinforce the "handcrafted" patisserie vibe.

## Components

### WhatsApp Button
- **Shape:** Fully rounded pill (rounded-full)
- **Primary:** Green (#25D366) with white text, large padding for touch targets.
- **Hover / Focus:** Slightly darker green (#1ea855), lifts up (-translate-y-0.5), shadow increases.

### Custom Order Steps
- **Shape:** Number indicators are perfectly round (rounded-full).
- **Background:** Primary pastel pink (#F9C4D2).
- **Typography:** Serif, bold, dark gray (#4A4A4A).

## Do's and Don'ts

### Do:
- **Do** prioritize large, high-quality photography of the pastries; let the food be the primary color source.
- **Do** make the primary ordering channels (PedidosYa, WhatsApp) the most visually distinct elements on the page.
- **Do** maintain high contrast for all text, especially over colored backgrounds or images, ensuring mobile readability.

### Don't:
- **Don't** use stark, pure white (#FFFFFF) backgrounds; rely on warm neutrals to maintain the bakery feel.
- **Don't** use generic, corporate-feeling UI components; inject the "Organic & Hand-crafted" component philosophy into every button and card.
- **Don't** bury the cat (Giannis) origin story; find a playful, subtle way to include it as a delightful brand moment.