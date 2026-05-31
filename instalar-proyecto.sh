#!/bin/bash
# =============================================================
# INSTALACIÓN MANUAL — Pastelería Web
# Astro + Tailwind CSS v4 (via @tailwindcss/vite)
# =============================================================
# Requisitos previos: Node.js >= 18.17.1, npm >= 9
# Verificar con: node -v && npm -v
# =============================================================

set -e  # Detener el script si algún comando falla

echo ""
echo "🎂 Iniciando instalación del proyecto pastelería..."
echo ""

# -------------------------------------------------------------
# 1. CREAR PROYECTO ASTRO
# -------------------------------------------------------------
# echo "📦 Paso 1: Creando proyecto Astro..."
# npm create astro@latest pasteleria-web -- \
#   --template minimal \
#   --typescript strict \
#   --no-install \
#   --no-git

# cd pasteleria-web

# echo "✅ Proyecto Astro creado."

# -------------------------------------------------------------
# 2. INSTALAR DEPENDENCIAS BASE
# -------------------------------------------------------------
# echo ""
# echo "📦 Paso 2: Instalando dependencias de Astro..."
# npm install

# echo "✅ Dependencias base instaladas."

# -------------------------------------------------------------
# 3. INSTALAR TAILWIND CSS v4 (método recomendado por Astro)
# El plugin @tailwindcss/vite es el método oficial para Astro
# con Vite — NO usar tailwindcss/postcss en proyectos Astro.
# -------------------------------------------------------------
# echo ""
# echo "🎨 Paso 3: Instalando Tailwind CSS v4 via @tailwindcss/vite..."
# npm install tailwindcss @tailwindcss/vite

# echo "✅ Tailwind CSS v4 instalado."

# -------------------------------------------------------------
# 4. CONFIGURAR TAILWIND EN astro.config.mjs
# -------------------------------------------------------------
echo ""
echo "⚙️  Paso 4: Configurando Tailwind en astro.config.mjs..."

cat > astro.config.mjs << 'EOF'
// @ts-check
import { defineConfig } from 'astro/config';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
  vite: {
    plugins: [
      tailwindcss(),
    ],
  },
});
EOF

echo "✅ astro.config.mjs configurado."

# -------------------------------------------------------------
# 5. CREAR ARCHIVO CSS GLOBAL CON VARIABLES DE DISEÑO
# -------------------------------------------------------------
echo ""
echo "🎨 Paso 5: Creando archivo CSS global con paleta de colores..."

mkdir -p src/styles

cat > src/styles/global.css << 'EOF'
@import "tailwindcss";

/* =============================================
   VARIABLES DE DISEÑO — Pastelería
   ============================================= */
@layer base {
  :root {
    /* Paleta de colores */
    --color-primary:    #F9C4D2;   /* rosa pastel claro — dominante */
    --color-secondary:  #FDEEF3;   /* rosa muy claro — fondos de sección */
    --color-accent:     #E8A0B4;   /* rosa medio — hover, bordes */
    --color-text:       #1A1A1A;   /* negro oscuro — textos principales */
    --color-text-soft:  #4A4A4A;   /* gris oscuro — textos secundarios */
    --color-white:      #FFFFFF;
    --color-surface:    #FFF7F9;   /* fondo general de la página */
  }

  html {
    scroll-behavior: smooth;
    background-color: var(--color-surface);
    color: var(--color-text);
  }

  body {
    font-family: 'DM Sans', sans-serif;
    -webkit-font-smoothing: antialiased;
  }

  h1, h2, h3, h4 {
    font-family: 'Playfair Display', serif;
  }
}
EOF

echo "✅ CSS global creado con variables de diseño."

# -------------------------------------------------------------
# 6. CREAR ESTRUCTURA DE CARPETAS
# -------------------------------------------------------------
echo ""
echo "📁 Paso 6: Creando estructura de carpetas..."

mkdir -p src/components
mkdir -p src/layouts
mkdir -p src/assets/images

echo "✅ Estructura de carpetas creada."

# -------------------------------------------------------------
# 7. CREAR BaseLayout.astro CON FUENTES Y METADATA BASE
# -------------------------------------------------------------
echo ""
echo "🏗️  Paso 7: Creando BaseLayout.astro..."

cat > src/layouts/BaseLayout.astro << 'EOF'
---
// BaseLayout.astro
// TODO: Actualizar title y description con info real del negocio
interface Props {
  title?: string;
  description?: string;
}

const {
  title = "[Nombre de la Pastelería]",
  description = "Pastelería artesanal. Postres, tortas y pedidos personalizados."
} = Astro.props;
---
<!doctype html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="description" content={description} />
    <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
    <title>{title}</title>

    <!-- Google Fonts: preconnect para performance -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,500;0,700;1,400&family=DM+Sans:wght@300;400;500&family=Dancing+Script:wght@600&display=swap"
      rel="stylesheet"
    />

    <!-- CSS Global -->
    <link rel="stylesheet" href="/src/styles/global.css" />
  </head>
  <body>
    <slot />
  </body>
</html>
EOF

echo "✅ BaseLayout.astro creado."

# -------------------------------------------------------------
# 8. ACTUALIZAR index.astro
# -------------------------------------------------------------
echo ""
echo "📄 Paso 8: Actualizando index.astro..."

cat > src/pages/index.astro << 'EOF'
---
// index.astro — Página principal
// Importar componentes a medida que se vayan creando
import BaseLayout from '../layouts/BaseLayout.astro';
---

<BaseLayout title="[Nombre de la Pastelería] — Pastelería Artesanal">
  <!-- Los componentes se agregarán aquí -->
  <main>
    <p style="padding: 2rem; text-align: center; font-family: 'Playfair Display', serif; font-size: 2rem;">
      🎂 Proyecto listo. Ahora agregá los componentes.
    </p>
  </main>
</BaseLayout>
EOF

echo "✅ index.astro listo."

# -------------------------------------------------------------
# 9. VERIFICAR INSTALACIÓN
# -------------------------------------------------------------
echo ""
echo "🔍 Paso 9: Verificando instalación..."

# Verificar que los archivos clave existen
files=(
  "astro.config.mjs"
  "package.json"
  "src/layouts/BaseLayout.astro"
  "src/pages/index.astro"
  "src/styles/global.css"
)

all_ok=true
for file in "${files[@]}"; do
  if [ -f "$file" ]; then
    echo "  ✅ $file"
  else
    echo "  ❌ FALTA: $file"
    all_ok=false
  fi
done

# -------------------------------------------------------------
# RESULTADO FINAL
# -------------------------------------------------------------
echo ""
if [ "$all_ok" = true ]; then
  echo "=============================================="
  echo "  ✅ INSTALACIÓN COMPLETA"
  echo "=============================================="
  echo ""
  echo "  Próximos pasos:"
  echo ""
  echo "  1. Iniciar servidor de desarrollo:"
  echo "     cd pasteleria-web && npm run dev"
  echo ""
  echo "  2. Abrir en el navegador:"
  echo "     http://localhost:4321"
  echo ""
  echo "  3. Pegar el prompt de Copilot y comenzar"
  echo "     a construir los componentes."
  echo ""
  echo "  4. Build de producción cuando esté listo:"
  echo "     npm run build"
  echo "     npm run preview"
  echo ""
else
  echo "⚠️  Instalación incompleta. Revisar errores arriba."
fi
