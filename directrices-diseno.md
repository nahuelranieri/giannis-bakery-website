# 📐 Directrices de Diseño — Pastelería Web
### Guía de referencia para el equipo de contenido y diseño

---

## 🎨 Paleta de colores

| Nombre | Hex | Uso |
|--------|-----|-----|
| Rosa Pastel (primario) | `#F9C4D2` | Fondos de cards, badges, acentos principales |
| Rosa Muy Claro (superficie) | `#FDEEF3` | Fondo de secciones alternadas |
| Rosa Medio (acento) | `#E8A0B4` | Hover states, bordes, íconos |
| Negro Oscuro (texto) | `#1A1A1A` | Textos principales, footer background |
| Gris Oscuro (texto suave) | `#4A4A4A` | Textos secundarios, descripciones |
| Blanco | `#FFFFFF` | Fondos de cards, contrastes |
| Blanco Rosado (fondo general) | `#FFF7F9` | Background base de toda la página |

---

## 🔤 Tipografía

| Fuente | Peso | Uso |
|--------|------|-----|
| **Playfair Display** | 400, 500, 700 | Títulos de sección, nombres de productos, headings |
| **Playfair Display** *italic* | 400 | Subtítulos, taglines, citas |
| **DM Sans** | 300, 400, 500 | Cuerpo de texto, descripciones, precios, navegación |
| **Dancing Script** | 600 | Detalles decorativos (máx. 2-3 usos en toda la página) |

---

## 🖼️ Tamaños de Imágenes Recomendados

> **Importante:** Todas las imágenes deben entregarse en formato `.webp` (preferido) o `.jpg` de alta calidad. Nunca `.png` para fotografías.

---

### HERO (imagen principal)

| Versión | Dimensiones | Relación de aspecto | Uso |
|---------|-------------|---------------------|-----|
| Mobile | `800 × 1000 px` | 4:5 | Smartphones (< 768px) |
| Desktop | `1920 × 900 px` | ~2.1:1 | Pantallas grandes |
| Focal point | Centro-superior | — | El sujeto principal debe estar en el tercio superior para no quedar tapado por el overlay |

**Notas:**
- Elegir una imagen con zonas de baja complejidad visual (donde va el texto superpuesto)
- Evitar fondos muy claros — el overlay semitransparente necesita algo de contraste
- Peso máximo recomendado: **300 KB** (después de compresión)

---

### CARDS DE POSTRES (sección más importante)

| Versión | Dimensiones | Relación de aspecto |
|---------|-------------|---------------------|
| Estándar | `600 × 800 px` | 3:4 (vertical) |
| Mínimo aceptable | `300 × 400 px` | 3:4 |

**Notas:**
- Formato vertical obligatorio (3:4) — el diseño de cards usa este ratio fijo
- Fondo neutro o lifestyle: el producto debe ocupar al menos el 70% del encuadre
- Buena iluminación, preferentemente luz natural o estudio
- Consistencia entre todas las fotos (mismo fondo o mismo estilo de luz)
- Peso máximo por imagen: **120 KB**
- Cantidad de imágenes necesarias: **mínimo 6, ideal 8-12**

---

### CARDS DE TORTAS

| Versión | Dimensiones | Relación de aspecto |
|---------|-------------|---------------------|
| Mobile (card apaisada) | `800 × 450 px` | 16:9 |
| Desktop (card grande) | `700 × 525 px` | 4:3 |

**Notas:**
- Las tortas merecen fotos de mayor producción — mostrar corte transversal cuando sea posible
- Incluir fotos de ambientación (mesa, decoración) si están disponibles
- Peso máximo por imagen: **150 KB**
- Cantidad necesaria: **mínimo 4, ideal 6**

---

### CARDS DE SALADO

| Versión | Dimensiones | Relación de aspecto |
|---------|-------------|---------------------|
| Estándar | `500 × 500 px` | 1:1 (cuadrado) |

**Notas:**
- Formato cuadrado para uniformidad en el grid
- Fondo limpio o superficie de madera/mármol
- Peso máximo por imagen: **100 KB**
- Cantidad necesaria: **mínimo 4, ideal 6-8**

---

### SECCIÓN PEDIDOS PERSONALIZADOS

| Elemento | Dimensiones | Relación de aspecto |
|----------|-------------|---------------------|
| Imagen decorativa desktop | `600 × 700 px` | ~6:7 |
| Imagen alternativa mobile | `800 × 400 px` | 2:1 |

**Notas:**
- Puede ser una foto de torta elaborada, o una foto de proceso (manos decorando)
- Transmitir artesanalidad y cuidado
- Peso máximo: **150 KB**

---

### LOGO

| Versión | Formato | Uso |
|---------|---------|-----|
| Principal (color) | SVG | Header, footer, og:image |
| Monotono oscuro | SVG | Footer sobre fondo oscuro |
| Favicon | `32 × 32 px` SVG o ICO | Pestaña del navegador |
| OG Image | `1200 × 630 px` JPG/PNG | Previsualización en redes sociales |

**Notas:**
- El SVG debe ser optimizado (sin capas innecesarias)
- Si solo existe versión raster, entregar PNG con fondo transparente a **400px de ancho mínimo**

---

## 📁 Estructura de carpetas para los assets

```
src/assets/images/
├── hero/
│   ├── hero-mobile.webp        (800×1000)
│   └── hero-desktop.webp       (1920×900)
├── postres/
│   ├── alfajor.webp            (600×800)
│   ├── macaron.webp            (600×800)
│   ├── muffin.webp             (600×800)
│   └── ...
├── tortas/
│   ├── torta-cumpleanos.webp   (700×525)
│   ├── torta-boda.webp         (700×525)
│   └── ...
├── salado/
│   ├── empanadas.webp          (500×500)
│   ├── medialunas.webp         (500×500)
│   └── ...
├── pedidos/
│   └── pedidos-hero.webp       (600×700)
└── logo/
    ├── logo.svg
    ├── logo-mono.svg
    └── og-image.jpg            (1200×630)
```

---

## 📱 Breakpoints del diseño

| Nombre | Ancho mínimo | Dispositivo objetivo |
|--------|-------------|----------------------|
| Base (mobile) | `0px` | iPhone SE, smartphones compactos |
| `sm` | `640px` | Smartphones grandes |
| `md` | `768px` | Tablets portrait |
| `lg` | `1024px` | Tablets landscape, laptops |
| `xl` | `1280px` | Desktops estándar |
| `2xl` | `1536px` | Pantallas grandes |

---

## ⚡ Checklist de entrega de imágenes

Antes de entregar las imágenes al desarrollador, verificar:

- [ ] Todas en formato `.webp` (usar [Squoosh](https://squoosh.app) o [CloudConvert](https://cloudconvert.com) si es necesario)
- [ ] Cada imagen respeta el ratio de aspecto indicado arriba
- [ ] Peso máximo respetado por categoría
- [ ] Nombres de archivo en minúsculas, sin espacios ni acentos (usar `-` como separador)
- [ ] Al menos una imagen por producto/categoría listado en el sitio
- [ ] Logo entregado en SVG con versión color y monotono

---

## 🔗 Información de contacto a completar

Los siguientes datos deben reemplazarse en el código (buscar los comentarios `<!-- DATO: completar con info real -->`):

- [ ] Nombre de la pastelería
- [ ] Dirección física
- [ ] Teléfono / WhatsApp (con código de país: `+54 9 11 XXXX-XXXX`)
- [ ] Email de contacto
- [ ] Usuario de Instagram (`@usuario`)
- [ ] Usuario de TikTok (`@usuario`)
- [ ] Horarios de atención (días y horas)
- [ ] Zonas de envío / entrega

---

*Documento generado para el proyecto de sitio web — Pastelería Artesanal*
*Actualizar a medida que el proyecto evolucione.*
