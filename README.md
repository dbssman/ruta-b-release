# Ruta B — artefactos de publicación

Este repositorio contiene **solo la build estática de producción** (`dist/`) y la configuración de hosting (Dockerfile + nginx) de **Ruta B**, la app de estudio del teórico del permiso B (DGT).

- Código fuente (repositorio **privado**): https://github.com/dbssman/ruta-b
- Build generada con `npm run build` (Vite + PWA) desde el commit indicado en `SOURCE_COMMIT`.
- La imagen pública se publica en `ghcr.io/dbssman/ruta-b-app:latest` y se sirve en Railway con nginx (escucha en `$PORT`).

Ruta B es material de estudio no oficial, no afiliado a la DGT. Fuentes: BOE y DGT.
