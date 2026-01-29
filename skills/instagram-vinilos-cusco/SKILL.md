---
name: instagram-vinilos-cusco
description: Genera posts de Instagram para la tienda Vinilos Cusco. Usa este skill cuando el usuario solicite crear publicaciones de Instagram sobre discos de vinilo, álbumes musicales, o cuando proporcione una lista de discos para promocionar. El skill busca información sobre los álbumes y genera posts optimizados con el formato de la marca, incluyendo emojis, descripción atractiva, tracks destacados, call-to-action y hashtags relevantes.
---

# Instagram Posts para Vinilos Cusco

## Overview

Este skill automatiza la creación de posts de Instagram para Vinilos Cusco, una tienda de discos de vinilo en Cusco, Perú. El skill busca información sobre álbumes musicales y genera posts atractivos siguiendo el formato y estilo de la marca.

## Workflow

### 1. Recibir Lista de Discos

Cuando el usuario proporciona una lista de discos (puede ser nombres de álbumes, artistas, o combinaciones), procede con los siguientes pasos:

### 2. Buscar Información de Cada Álbum

Para cada disco en la lista, usa `web_search` para obtener:
- Nombre completo del artista
- Título exacto del álbum
- Año de lanzamiento
- Género musical
- Información histórica y cultural relevante
- Tracks más populares o representativos (2-3)
- Anécdotas interesantes sobre la producción o impacto del álbum

**Tips de búsqueda:**
- Usa búsquedas específicas: "[artista] [álbum] año lanzamiento"
- Busca información sobre la importancia cultural o premios
- Verifica información en múltiples fuentes si es necesario

### 3. Generar el Post

Con la información recopilada, genera un post que siga esta estructura:

**Componentes del post:**

1. **Hook inicial** (1 línea): Descripción cautivadora del álbum con emoji relevante según género
   - Rock/Rock Latino: 🎸
   - Pop: 💿 ✨
   - Electronic/Dance: 🎧 🎛️
   - Hip Hop/Rap: 🎤 🔥
   - Jazz: 🎷 🎺
   - Indie/Alternative: 🎵 🌟

2. **Descripción principal** (2-3 líneas): 
   - Año y contexto histórico
   - Importancia del álbum (por qué es memorable)
   - Anécdotas relevantes

3. **Tracks destacados** (1 línea):
   - Formato: `Includes hits como "Track 1", "Track 2" y "Track 3".`

4. **Frase de cierre** (1 línea):
   - Siempre usa: `Una producción épica que sigue siendo relevante. Imprescindible en cualquier colección.`

5. **Call to action** (2 líneas):
   ```
   ➡️ Reserva tu copia ahora. Contacta por DM para consultar stock.
   ```

6. **Hashtags** (5-8 total):
   - Hashtag del artista (sin espacios)
   - Hashtag del álbum (sin espacios)
   - 1-2 hashtags del género
   - 3-4 hashtags genéricos de vinilo (#VinylCollector, #VinylCommunity, #Vinilo, #MusicaEnVinilo, #ColeccionDeVinilos)

**Frases clave para usar:**
- "La obra maestra de..."
- "El álbum que definió..."
- "Un clásico imprescindible..."
- "La joya de la colección..."
- "El disco que cambió..."

**Longitud:**
- Mantener entre 150-200 palabras
- No exceder 2200 caracteres

### 4. Presentar los Posts

Presenta cada post en un formato claro y separado, listo para copiar y pegar directamente en Instagram.

## Ejemplo de Uso

**Usuario:** "Crea posts para estos discos: Invisible de La Ley, OK Computer de Radiohead, y Thriller de Michael Jackson"

**Proceso:**
1. Buscar información sobre "Invisible La Ley 1995"
2. Buscar información sobre "OK Computer Radiohead 1997"
3. Buscar información sobre "Thriller Michael Jackson 1982"
4. Generar 3 posts siguiendo el formato establecido

## Referencias

Para ver ejemplos completos de posts y guías de estilo detalladas, consulta:
- `references/ejemplos_posts.md` - Contiene ejemplos de posts por género y guías de estilo completas

## Script Auxiliar

El skill incluye un script Python para formatear posts:
- `scripts/generate_post.py` - Formatea un post dado un diccionario con información del álbum

Sin embargo, normalmente no es necesario ejecutar este script. Claude puede generar los posts directamente siguiendo las instrucciones del workflow.
