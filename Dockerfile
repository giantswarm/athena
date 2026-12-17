FROM gsoci.azurecr.io/giantswarm/alpine:3.25.1

RUN apk add --no-cache ca-certificates

ARG TARGETARCH
COPY athena-linux-${TARGETARCH} /athena

ENTRYPOINT ["/athena"]
