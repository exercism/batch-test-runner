FROM alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf

RUN apk update && apk add --no-cache jq wine

# Wine 10.19 segfaults if the prefix is created on overlayfs during `docker build`.
RUN WINEPREFIX=/tmp/wine wineboot --init \
    && wineserver --wait \
    && mv /tmp/wine /root/.wine

WORKDIR /opt/test-runner
COPY . .
ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
