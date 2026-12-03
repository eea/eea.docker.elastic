FROM docker.elastic.co/elasticsearch/elasticsearch:8.19.26


USER root

RUN mv /usr/local/bin/docker-entrypoint.sh /usr/local/bin/elastic-entrypoint.sh

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY config /usr/share/elasticsearch/config

RUN chown -R 1000:0 /usr/share/elasticsearch

