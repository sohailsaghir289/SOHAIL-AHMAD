# Docker server builds this image after Jenkins copies the repo over SSH
FROM nginx:alpine

# Remove the default nginx page and copy our website in
RUN rm -rf /usr/share/nginx/html/*
COPY index.html style.css /usr/share/nginx/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
