ARG CLI_IMAGE
FROM ${CLI_IMAGE} AS cli

FROM uselagoon/solr-9-drupal:latest

COPY --from=cli /app/web/modules/contrib/search_api_solr/jump-start/solr9/config-set/ /solr-conf/conf

CMD solr-recreate drupal /solr-conf && solr-foreground
