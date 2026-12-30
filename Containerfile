# Container image for the GenAI Chat frontend.
# Serves a single HTML file using Apache httpd on UBI9.
# No build step needed — just copy the HTML and serve.
FROM registry.access.redhat.com/ubi9/httpd-24:latest

# Copy the chat UI into the web server's document root
COPY index.html /var/www/html/

# httpd listens on port 8080 (non-root)
EXPOSE 8080

# Remove ssl.conf at startup because the image includes it by default
# and it expects TLS certs that don't exist. We don't need SSL inside
# the container — TLS is handled by the OpenShift route (Edge termination).
# The rm runs at startup because the build user can't delete it during build.
CMD ["sh", "-c", "rm -f /etc/httpd/conf.d/ssl.conf && httpd -D FOREGROUND"]
