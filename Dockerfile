# FRIDAY Search
FROM searxng/searxng:latest

ENV GRANIAN_HOST=0.0.0.0

COPY settings.yml /usr/local/searxng/friday-settings.yml
COPY render-entrypoint.sh /usr/local/searxng/friday-entrypoint.sh

RUN chmod +x /usr/local/searxng/friday-entrypoint.sh

EXPOSE 8080

ENTRYPOINT ["/usr/local/searxng/friday-entrypoint.sh"]
