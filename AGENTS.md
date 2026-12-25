# Guía para trabajar en luisrlp-landing

Sitio personal de Luis R. Lomeli (`https://luisrlp.com`) y hub interno de apps.
Proyecto estático en HTML/CSS/JS puro servido con Nginx; sin framework, sin
build y sin backend.

## Contexto

- **Sitio principal** (`frontend/index.html`): página profesional de Luis R.
  Lomeli, fundador de Aytencargo. Presenta su trabajo y servicios para clientes.
- **Tarjeta de presentación** (`frontend/tarjeta/`): vista para presentar tu
trabajo desde el celular; incluye vCard y QR a `luisrlp.com`.
- **Apps internas** (`frontend/apps/`): landing anterior con accesos a los
  servicios personales. Debe seguir funcionando, pero **no debe enlazarse desde
  el sitio principal** ni indexarse.
- El repo corresponde a `luisrlp.com`; su remoto actual es
  `git@github.com:lrolomeli/all-node-app.git`.

## Datos de contacto públicos

- Nombre: Luis R. Lomeli
- Empresa: Aytencargo
- Teléfono / WhatsApp: 332 892 3965 (`https://wa.me/523328923965`)
- Correo: lro.lomeli@gmail.com
- Empresas mencionables: Aytencargo, Plásticos Plasa de Guadalajara, Continental.

## Reglas

- No enlazar ni mencionar `/apps` desde el sitio principal.
- Mantener `/apps` con `X-Robots-Tag: noindex, nofollow` y `robots.txt`
  `Disallow: /apps`.
- No hay contraseña en `/apps`; es solo ocultamiento por ruta, por decisión del
  usuario.
- Respetar `prefers-reduced-motion`.
- No hacer commit automáticamente sin preguntar; usar `[skip ci]` en commits
  cuando corresponda.
- Actualizar `?v=` en CSS/JS al editarlos.
- No introducir frameworks ni build salvo que el usuario lo pida.

## Rutas

- `/` — sitio profesional.
- `/tarjeta/` — tarjeta de presentación.
- `/apps/` — hub interno de apps (oculto).

## Deploy

```bash
./deploy.sh
# o
docker compose up -d --build
```
