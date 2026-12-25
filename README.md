# luisrlp.com

Sitio personal y profesional de **Luis R. Lomeli**, fundador de Aytencargo.
Presenta su trabajo en soluciones digitales para negocios: plataformas web,
automatización, IoT y software industrial. Es una landing **estática en
HTML/CSS/JS puro**, servida por Nginx: sin framework, sin build y sin backend.

- Sitio principal: `https://luisrlp.com/`
- Tarjeta de presentación: `https://luisrlp.com/tarjeta/`
- Hub interno de apps: `https://luisrlp.com/apps/` (sin enlaces públicos y con
  `noindex, nofollow`)

## Contenido

- **Sitio principal (`frontend/index.html`)**
  - Presentación de trabajo, servicios y proyectos destacados para clientes.
  - Experiencia con Aytencargo, Plásticos Plasa de Guadalajara y Continental.
  - Proyectos destacados: Aytencargo, Home Hub / Room Automation,
    HMI Máquina Ma1 y soluciones para Plásticos Plasa de Guadalajara.
  - Proyectos secundarios: BlueLock Stats, QRP y sistemas embebidos.
  - Contacto: WhatsApp/teléfono `3328923965`, correo `lro.lomeli@gmail.com`.

- **Tarjeta de presentación (`frontend/tarjeta/`)**
  - Página para presentar tu trabajo desde el celular.
  - Botones de WhatsApp, teléfono, correo y descarga de contacto `.vcf`.
  - QR que abre `https://luisrlp.com`.

- **Apps internas (`frontend/apps/`)**
  - Se conserva la landing anterior con los accesos a Room Automation, Movies,
    Photos, Fut, Fitness, Cessna y Files.
  - No está enlazada desde el sitio principal.
  - `nginx.conf` agrega `X-Robots-Tag: noindex, nofollow` y `robots.txt` tiene
    `Disallow: /apps`.

## Estructura

```text
frontend/
  index.html              # sitio profesional
  styles.css              # estilos del sitio
  app.js                  # menú móvil, reveal y nav activo
  robots.txt              # bloquea indexación de /apps
  nginx.conf
  Dockerfile
  apps/                   # landing interna anterior
    index.html
    styles.css
    app.js
  img/projects/
    aytencargo.webp       # captura del sitio de Aytencargo
  tarjeta/
    index.html            # tarjeta de presentación
    styles.css
    luis-r-lomeli.vcf     # contacto descargable
    qr.svg                # QR a https://luisrlp.com
docker-compose.yml        # landing en http://localhost:3000
```

> **Caché:** el HTML se sirve con `no-cache`, y CSS/JS con caché larga. Al editar
> `styles.css` o `app.js`, sube el `?v=` en las etiquetas `<link>`/`<script>` del
> HTML correspondiente.

## Desarrollo

Solo necesitas un servidor estático:

```bash
npm run dev            # python3 -m http.server 5173 --directory frontend
```

Abre `http://localhost:5173`.

Pruebas rápidas de rutas:

- `http://localhost:5173/` → sitio profesional
- `http://localhost:5173/tarjeta/` → tarjeta de presentación
- `http://localhost:5173/apps/` → hub interno de apps
- `http://localhost:5173/robots.txt` → reglas de rastreo

## Deploy (Docker)

```bash
docker compose up -d --build
```

Sirve la landing en `http://localhost:3000`.

Si despliegas desde el VPS:

```bash
./deploy.sh
```
