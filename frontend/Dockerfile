FROM nginx:stable-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html styles.css app.js robots.txt /usr/share/nginx/html/
COPY img /usr/share/nginx/html/img
COPY apps /usr/share/nginx/html/apps
COPY tarjeta /usr/share/nginx/html/tarjeta

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
