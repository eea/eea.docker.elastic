FROM docker.elastic.co/elasticsearch/elasticsearch:8.19.26


USER root

# Remove the inference module: on any license (incl. basic) it lets API users create
# endpoints with an arbitrary "url" that Elasticsearch then calls (SSRF / open proxy).
# There is no setting to disable it. Side effect: semantic_text fields and _inference are unavailable.
RUN rm -rf /usr/share/elasticsearch/modules/x-pack-inference

RUN mv /usr/local/bin/docker-entrypoint.sh /usr/local/bin/elastic-entrypoint.sh

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY config /usr/share/elasticsearch/config

RUN chown -R 1000:0 /usr/share/elasticsearch

