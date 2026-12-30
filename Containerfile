# Container image for the GenAI Chat frontend.
# Serves a single HTML file using Apache httpd on UBI9.
# No build step needed — just copy the HTML and serve.
FROM registry.access.redhat.com/ubi9/httpd-24:latest

# Remove ssl.conf — it expects TLS certs that don't exist.
# TLS is handled by the OpenShift route (Edge termination).
# Use a wildcard to handle the file even if permissions block direct rm.
USER 0
RUN rm -f /etc/httpd/conf.d/ssl.conf
USER 1001

# Copy the chat UI into the web server's document root
COPY index.html /var/www/html/

# httpd listens on port 8080 (non-root)
EXPOSE 8080
