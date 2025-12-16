FROM docker.io/grafana/grafana:12.3.1@sha256:adaf2d6b44c7e2b711b931b98be153778d313806582a24eab21178804fac2976

# renovate: datasource=github-release depName=VictoriaMetrics/victorialogs-datasource
ENV DATASOURCE_VERSION=v0.7.0

USER root

RUN curl -L https://github.com/VictoriaMetrics/victorialogs-datasource/releases/download/${DATASOURCE_VERSION}/victorialogs-datasource-${DATASOURCE_VERSION}.tar.gz -o /tmp/plugin.tar.gz \
    && mkdir -p /usr/share/grafana/plugins \
    && tar -xf /tmp/plugin.tar.gz -C /usr/share/grafana/plugins/ \
    && chown -R grafana:root /usr/share/grafana/plugins \
    && rm /tmp/plugin.tar.gz

ENV GF_PATHS_PLUGINS=/usr/share/grafana/plugins

USER grafana
