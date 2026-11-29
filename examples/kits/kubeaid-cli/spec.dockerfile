FROM debian:bookworm-slim AS build
ARG TARGETARCH
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl
RUN set -eu; \
    case "$TARGETARCH" in \
      amd64) asset=kubeaid-cli_Linux_x86_64.tar.gz; sha256=0d4b4f26785618e166c64449781cfce3227d50892528df9eb2c6ca768e69ddd8 ;; \
      arm64) asset=kubeaid-cli_Linux_arm64.tar.gz; sha256=104a423b87131040d8fea0f6eb7e612b8d1d78e90fd573b0946e95ed825c8c02 ;; \
      *) echo "Unsupported architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    curl --proto '=https' --tlsv1.2 -fsSL -o /tmp/kubeaid.tar.gz \
      "https://github.com/Obmondo/kubeaid-cli/releases/download/v0.32.0/$asset"; \
    echo "$sha256  /tmp/kubeaid.tar.gz" | sha256sum -c -; \
    mkdir -p /out/usr/local/bin; \
    tar -C /out/usr/local/bin -xzf /tmp/kubeaid.tar.gz kubeaid-cli

FROM scratch
COPY --from=build /out/ /
