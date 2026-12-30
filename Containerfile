# Container image for the GenAI Chat frontend.
# Serves a single HTML file using Apache httpd on UBI9.
# No build step needed — just copy the HTML and serve.
FROM registry.access.redhat.com/ubi9/httpd-24:latest

# Copy the chat UI into the web server's document root
COPY index.html /var/www/html/

# httpd listens on port 8080 (non-root)
EXPOSE 8080

CMD ["httpd", "-D", "FOREGROUND"]
