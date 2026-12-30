# Imagen de produccion de Ruta B a partir de la build estatica verificada (dist/).
FROM nginx:1.29-alpine
# Valor por defecto para ejecutar en cualquier host Docker; Railway inyecta PORT.
ENV PORT=8080
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY dist /usr/share/nginx/html
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- "http://127.0.0.1:${PORT:-8080}/" >/dev/null 2>&1 || exit 1
CMD ["nginx", "-g", "daemon off;"]
