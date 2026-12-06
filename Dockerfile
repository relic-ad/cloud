# Runtime image for the panel. CI (.github/workflows/deploy.yml) builds the release binary and the
# front end first and assembles them in dist/skyport-panel, the same layout as the release tarball.
FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates tzdata \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --system --uid 10001 --home-dir /app --shell /usr/sbin/nologin app

WORKDIR /app
COPY --chown=10001:10001 dist/skyport-panel/ /app/

USER 10001
EXPOSE 8000
ENV SERVER_HOST=0.0.0.0 SERVER_PORT=8000
ENTRYPOINT ["/app/skyport-panel"]
CMD ["serve"]
