# Landing page — Paula Arias

Todo vive en `index.html` (HTML, CSS y JS en un solo archivo). No hay que instalar nada:
ábrelo con doble clic.

---

## 1. Cómo funciona el ES / EN

Cada texto está escrito **dos veces**, uno al lado del otro:

```html
<span class="t" lang="es">Estrategia digital</span><span class="t" lang="en">Digital strategy</span>
```

El botón `ES · EN` del menú cambia un atributo en `<html>` y el CSS oculta el idioma que no
toca. **Regla al editar: si cambias un texto, cambia también su pareja.**

La página recuerda el idioma elegido y, la primera vez, detecta el del navegador.

---

## 2. Qué falta por completar

| Qué | Dónde |
|---|---|
| **Tu foto** | Sección HERO: cambia `<div class="portrait">…</div>` por `<img src="foto.jpg" alt="Paula Arias">` y deja la foto junto al `index.html` |
| **Los videos y las imágenes** | Copiarlos a las carpetas `videos/` e `imagenes/` con los nombres de la tabla del punto 3 |

Todo lo demás ya está con tu información real: experiencia, educación, aptitudes, biografía
y las **13 piezas del portafolio** con sus enlaces a Instagram.

**Nota:** no hay correo en ninguna parte, tal como pediste. El único contacto es LinkedIn.

---

## 3. El portafolio

### Estado de los archivos

**Ya están puestos (9 videos, 1 imagen y 3 carruseles):**

| # | Pieza | Archivo |
|---|---|---|
| 04 | Post sobre bibliotecas · Cerlalc | `imagenes/04-cita-cerlalc.jpg` |
| 07 | Carrusel zodiaco · Paula Demattia | `imagenes/carrusel-zodiaco-demattia/01.jpg` … `12.jpg` |
| 16 | Campaña de apertura · Tacos María Bonita | `imagenes/carrusel-tacos-maria-bonita/01.jpg` … `03.jpg` |
| 01 | Premio Iberoamericano de Artes Visuales | `videos/01-presentacion-premio-artes-visuales.mp4` |
| 02 | Acompañamiento de edición · Smeat and Hueso | `videos/02-edicion-smeat-and-hueso.mp4` |
| 03 | Guía de edición · La Parrillada Colombiana | `videos/03-guia-edicion-parrillada-colombiana.mp4` |
| 05 | III Seminario Iberoamericano de Primera Infancia | `videos/05-seminario-primera-infancia.mp4` |
| 06 | Edición audiovisual · Paula DeMattia | `videos/06-edicion-paula-demattia.mp4` |
| 09 | Guion técnico y edición · Mezcaluna | `videos/09-guion-tecnico-mezcaluna.mp4` |
| 12 | Votación del Premio Iberoamericano | `videos/12-presentacion-votacion-premio.mp4` |
| 17 | Video de apertura · Tacos María Bonita | `videos/17-apertura-tacos-maria-bonita.mp4` |
| 18 | Manejo de redes · Supernova Podcast | `videos/18-supernova-podcast.mp4` |
| 19 | Presentación corporativa · Kaizen App | `imagenes/carrusel-kaizen-app/01.jpg` … `13.jpg` |

**No falta ningún archivo:** las 13 piezas del portafolio ya tienen su video o su imagen.

La pieza 19 son las 13 láminas del PDF original exportadas a JPG (1440×810). Si más
adelante cambias el PDF, hay que volver a exportar las láminas con los mismos nombres.

En `videos/` también está `13-crisis-smeat-and-hueso.mp4`, que hoy no lo usa ninguna
tarjeta: quedó de una versión anterior del portafolio.

Si prefieres otros nombres, cámbialos en el atributo `data-media` de cada tarjeta
dentro del `index.html`.

**Cómo se comporta:**

- La tarjeta muestra el primer fotograma del video. Al pasar el mouse, se reproduce en
  silencio como vista previa.
- Al hacer clic se abre grande, centrado, con controles y sonido. Se cierra con la ✕,
  con `Esc` o haciendo clic por fuera.
- **Si el archivo todavía no está, no pasa nada:** la tarjeta se queda con su ícono de
  color y el enlace a Instagram sigue funcionando. Puedes ir subiendo los videos de a poco.

### Carruseles de varias láminas

La tarjeta 07 lleva el atributo `data-carrusel`. Eso hace que la página, además de mostrar
la lámina `01.jpg`, busque sola `02.jpg`, `03.jpg`… hasta que no encuentre la siguiente.

Entonces basta con **soltar las láminas numeradas en la carpeta**, sin tocar el HTML:

```
imagenes/carrusel-zodiaco-demattia/
    01.jpg   ← esta es la portada, la que se ve en la tarjeta
    02.jpg
    03.jpg
    …
```

- Numeración de **dos dígitos** (`01`, `02`… no `1`, `2`) y sin saltos: si falta la `03`,
  la búsqueda se detiene ahí y las siguientes no aparecen.
- La tarjeta muestra un ícono de láminas y el número total en la esquina.
- Al abrirla aparecen flechas ‹ ›, un contador (`3 / 13`) y se puede navegar con las
  **flechas del teclado**. Da la vuelta al llegar al final.

Para convertir cualquier otra tarjeta en carrusel: agrégale `data-carrusel`, crea su
carpeta y apunta `data-media` a la primera lámina.

### Proporción de la miniatura (`data-formato`)

Normalmente no hay que tocar nada: los `.mp4` se muestran verticales (9:16) y las
imágenes en 4:5. Cuando eso no alcanza, se agrega `data-formato` al `<li>`:

| Valor | Para qué |
|---|---|
| `9x16` | Imagen vertical (1080×1920) que debe verse como un reel |
| `post` | Post cuadrado o 4:5. Miniatura en 4:5, la lámina llena toda la caja. Un post 4:5 encaja exacto; uno cuadrado pierde un 10% por costado, así que deja los textos hacia el centro |
| `lamina` | Presentación horizontal 16:9. Miniatura en 16:9 y la tarjeta ocupa **dos columnas**, porque en un ancho normal la lámina queda ilegible |

Los dos últimos mandan la tarjeta al final de la grilla. Es a propósito: esas piezas
son mucho más bajas que los reels y, si quedan intercaladas, las filas se ven
disparejas. Agrupadas al final, el portafolio se lee ordenado. Hoy usan `post` el
post de Cerlalc y el carrusel del zodiaco, y `lamina` la presentación de Kaizen App.

Cuando una pieza es horizontal, al abrirla en grande la ventana también se ensancha
sola (hasta 1180 px) y las flechas del carrusel se meten dentro de la imagen. Eso lo
decide el JS midiendo la pieza, no hay que configurar nada.

**Antes de publicar: comprime los videos pesados.**

Los 10 videos actuales suman unos **73 MB**. Funciona, pero tres se pueden bajar bastante:

| Archivo | Ahora | Ideal |
|---|---|---|
| `12-presentacion-votacion-premio.mp4` | 15,4 MB | 4–5 MB |
| `06-edicion-paula-demattia.mp4` | 13,5 MB | 4–5 MB |
| `01-presentacion-premio-artes-visuales.mp4` | 11,1 MB | 4–5 MB |

Bajarlos a ~5 MB cada uno deja el total en unos 45 MB y la página carga mucho más
rápido, sobre todo desde el celular.

Ya están comprimidos a 720×1280 desde su original en 4K el clip de Supernova
(`18-supernova-podcast.mp4`, 10,5 MB) y el de apertura de Tacos María Bonita
(`17-apertura-tacos-maria-bonita.mp4`, 6,4 MB; el 4K original quedó guardado en
`Descargas` como `17-apertura-tacos-maria-bonita-ORIGINAL-4K.mp4`).

- Para comprimir sin instalar nada: **freeconvert.com/video-compressor**.
  Con programa: **HandBrake** (gratis, preset "Fast 720p30").
- Los videos son verticales (9:16), así que 720 px de ancho es más que suficiente.
- Formato **MP4 (H.264)**. Si algún archivo nuevo es `.mov` del iPhone, conviértelo:
  hay navegadores que no lo reproducen.

### Categorías y filtros

Cada tarjeta lleva `data-cat` con **una o varias** categorías separadas por espacio:

```html
<li class="project accent-2" data-cat="guion copy">
```

Esa pieza aparece tanto en el filtro *Guion y concepto* como en *Copy y concepto*.
Valores disponibles: `diseno` · `edicion` · `guion` · `copy` · `camara`.

El texto que se ve en la tarjeta (el renglón pequeño en mayúsculas sobre el título)
es independiente del filtro: se escribe a mano en `<p class="project-cat">`. Hoy los
cinco rótulos en uso son **Diseño**, **Edición**, **Guion · Concepto · Copy**,
**Copy · Concepto** y **En cámara**.

Reparto actual de las 13 piezas (una pieza puede estar en varios filtros):

| Filtro | Piezas |
|---|---|
| Diseño | 1 |
| Edición | 3 |
| Guion y concepto | 6 |
| Copy y concepto | 6 |
| En cámara | 3 |

Para crear una categoría nueva, agrega su botón arriba y usa el mismo valor en `data-cat`:

```html
<button class="filter accent-4" data-filter="minueva" aria-pressed="false">
  <span class="t" lang="es">Mi categoría</span><span class="t" lang="en">My category</span>
</button>
```

### Pauta con resultados

Cada tarjeta de campaña lleva, en este orden: el *eyebrow* (`<p class="project-cat">`,
por ejemplo "Meta Ads · Video testing"), el título, la descripción, **tres datos
principales** con su etiqueta, el periodo y el botón "Ver caso".

Los tres datos van en `<ul class="campaign-stats">`, un renglón por dato, con la
etiqueta a la izquierda y la cifra a la derecha:

```html
<li><b>USD 499,66</b><small>Inversión</small></li>
```

Ojo con los decimales: en español van con coma (`USD 1,68`, `13,6 K`) y en inglés con
punto (`USD 1.68`, `13.6K`). Como todo lo demás, van en su pareja de `<span class="t">`.

El botón "Ver caso" apunta al PDF de `data-informe`. Mientras el PDF no exista en la
carpeta `informes/`, el botón se queda apagado en gris y no se puede pulsar.

### El menú de arriba

"Portafolio" es un desplegable con tres destinos:

| Opción | A dónde lleva |
|---|---|
| Piezas y videos | `#portafolio` — la grilla de tarjetas |
| UX/UI | `#uxui` — el bloque de los cuatro casos |
| Ads | `#resultados` — Pauta con resultados |

En computador se abre al pasar el mouse y también con clic; en celular se despliega
hacia abajo, indentado. Para agregar otro destino basta con sumar un `<li>` dentro de
`<ul class="nav-sub">` y ponerle al bloque de destino un `id` con ese mismo nombre.

### Agregar una pieza

Copia un bloque `<li class="project …">` completo y cámbiale: la clase de color
(`accent-1` a `accent-6`), el `data-cat`, el `data-media` (archivo del video o imagen),
el badge (`Reel` o `Post`), los textos ES/EN y el `href` de Instagram.

---

## 4. Colores

**Seis acentos** que se reparten por toda la página. Están al inicio del `<style>`, en `:root`:

```css
--c1: #C4736A;   /* rosa terroso */
--c2: #D2694A;   /* terracota    */
--c3: #D3A03A;   /* mostaza      */
--c4: #6F8C5C;   /* oliva        */
--c5: #2E6E6E;   /* petróleo     */
--c6: #8A4F63;   /* ciruela      */
```

Cada uno tiene su versión suave (`--c1-s`, `--c2-s`, …) que se usa para fondos y hovers.

**Cómo se aplican:** con las clases `.accent-1` … `.accent-6`. Ponle una a cualquier bloque
(tarjeta, sección, botón) y todo lo que esté adentro se pinta de ese color. Por ejemplo,
para volver mostaza una tarjeta del portafolio, cámbiale la clase a `accent-3`.

**Neutros de fondo:**

```css
--cream:    #FBF6F0;   /* fondo principal        */
--sand:     #F6EADB;   /* sección Experiencia    */
--blush:    #FAE7E2;   /* Portafolio y Contacto  */
--espresso: #221913;   /* secciones oscuras      */
```

**Tipografía:** dos familias, definidas junto a los colores en `:root`:

```css
--display: "Fraunces";   /* títulos: serif suave y redondeada, con carácter */
--text:    "Bitter";     /* texto, menú y botones: slab serif amigable */
```

Se cargan desde Google Fonts en la línea `<link ... fonts.googleapis.com ...>` del `<head>`.
Si quieres probar otras, cambia esa línea **y** los dos valores de arriba: el resto de la
página los usa siempre a través de `var(--display)` y `var(--text)`, así que no hay que
tocar nada más.

**Ritmo de la página:** hero con manchas de color → franja negra en movimiento →
sección oscura (Sobre mí) → crema (Aptitudes) → rosado (Portafolio) → arena (Experiencia)
→ oscura (Educación) → rosado (Contacto).

---

## 5. Publicarla en internet (gratis)

**Más rápido — Netlify Drop:** entra a `app.netlify.com/drop` y arrastra la carpeta completa.
Te da una URL al instante.

**Con más control — GitHub Pages:** sube la carpeta a un repositorio, entra a
*Settings → Pages* y elige la rama `main` con la carpeta raíz.

---

## 7. En celular

La página está ajustada y probada a 375×812 (tamaño de iPhone típico):

- **Una sola columna** en portafolio, aptitudes, cifras y educación; el menú se vuelve
  hamburguesa y las dos columnas de "Sobre mí" se apilan.
- **Botones grandes:** todo lo que se toca mide al menos 44 px de alto (filtros, ES/EN,
  hamburguesa, botones y enlaces de las tarjetas). En escritorio siguen compactos.
- **Carga diferida:** los videos e imágenes solo se descargan cuando su tarjeta se acerca
  a la pantalla. Al abrir la página desde el celular se piden 2 o 3 archivos, no los 15.
  Esto es lo que más se nota con los videos de 57 MB.
- **Sin scroll horizontal** en ninguna sección.
- El botón ▶ de las piezas se queda siempre visible en pantallas táctiles, donde no existe
  el "pasar el mouse".

Si agregas piezas nuevas, todo esto sigue funcionando solo: no hay que tocar nada.

---

## Notas

- Responsive: celular, tablet y computador. En móvil el menú se vuelve hamburguesa.
- Las fuentes vienen de Google Fonts: necesita internet para verse con la tipografía final.
  Sin conexión cae a fuentes del sistema y sigue viéndose bien.
- **Importante al editar:** guarda siempre en **UTF-8**. Si usas Bloc de notas, elige
  *Guardar como → Codificación: UTF-8*, o mejor usa VS Code o Notepad++. Si guardas en otra
  codificación, las tildes y las ñ se dañan.
