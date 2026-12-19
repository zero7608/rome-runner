FROM nginx:alpine
COPY index.html three.min.js /usr/share/nginx/html/
EXPOSE 80