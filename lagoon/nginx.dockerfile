ARG CLI_IMAGE
FROM ${CLI_IMAGE} as cli

FROM uselagoon/nginx-drupal:latest

RUN echo "~^drupalnyc.org http://www.drupalnyc.org\$request_uri;" >> /etc/nginx/redirects-map.conf

COPY --from=cli /app /app

COPY location_prepend.conf /etc/nginx/conf.d/drupal/location_prepend.conf
RUN fix-permissions /etc/nginx/conf.d/drupal/*

# Define where the Drupal Root is located
ENV WEBROOT=web
