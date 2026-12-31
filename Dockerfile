# FRIDAY Search - SearXNG backend for Render
FROM searxng/searxng:latest

# Render's load balancer must be able to reach the app inside the container.
ENV GRANIAN_HOST=0.0.0.0

# Install FRIDAY Search configuration at container startup.
COPY settings.yml /usr/local/searxng/friday-settings.yml
COPY render-entrypoint.sh /usr/local/searxng/friday-entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/usr/local/searxng/friday-entrypoint.sh"]
