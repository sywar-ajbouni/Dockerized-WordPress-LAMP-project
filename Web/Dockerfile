FROM nginx:1.27-alpine
LABEL maintainer="ISG Tunis" description="Nginx + FastCGI vers PHP-FPM (WordPress)"
RUN rm -f /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/wordpress.conf
EXPOSE 80
