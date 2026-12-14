# Roomi Designs — static site image
FROM nginx:1.27-alpine

# Replace default nginx vhost with ours (listens on 8081)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Ship the site
COPY . /usr/share/nginx/html

# nginx.conf declares "listen 80" by default; override to 8081 here
# so the Dockerfile is the single source of truth for the port.
RUN sed -i 's/listen 80;/listen 8081;/' /etc/nginx/conf.d/default.conf

EXPOSE 8081

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
    CMD wget -qO- http://127.0.0.1:8081/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
