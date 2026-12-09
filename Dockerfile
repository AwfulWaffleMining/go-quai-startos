# go-quai for StartOS: built from a pinned upstream tag and its commit.
# The tag is passed from startos/manifest/index.ts (images['go-quai'].source.dockerBuild.buildArgs).
ARG GO_QUAI_VERSION=v0.57.1
ARG GO_QUAI_COMMIT=6561a9f89a027fb5b76fbe75ecf48ffe93c8370d

# Upstream's own Dockerfile uses golang:1.23, but go.mod declares `go 1.24`,
# so build with 1.24 directly instead of relying on a toolchain download.
FROM golang:1.24-alpine AS builder
ARG GO_QUAI_VERSION
ARG GO_QUAI_COMMIT
RUN apk add --no-cache git make gcc musl-dev
WORKDIR /src
RUN git -c advice.detachedHead=false clone --depth 1 --branch "${GO_QUAI_VERSION}" https://github.com/dominant-strategies/go-quai.git . \
 && git checkout -q "${GO_QUAI_COMMIT}" \
 && test "$(git rev-parse HEAD)" = "${GO_QUAI_COMMIT}"

# Upstream crash fix, carried here until it lands in a go-quai release.
# PendingHeadersMap hands calculateFrontierPoints the result of
# GetBlockByHash without a nil check; that function dereferences it on its
# first line, so a hash the recentBlocks LRU still holds but the database no
# longer has takes the whole node down. Unfixed in v0.56.0, v0.56.1, v0.57.0,
# v0.57.1 and on main (6561a9f) -- the file is byte-identical in all five.
# `git apply` fails the build if the patch stops applying, which is what we
# want the next time GO_QUAI_COMMIT moves.
COPY patches/ /patches/
RUN git apply --verbose /patches/0001-nil-check-leader-block.patch

RUN go mod download && make go-quai

# Record every params file the source opens at runtime, so the runtime stage can
# assert it actually shipped them. v0.57.0 added founder_forfeiture_addresses.json
# to this set and a hard-coded COPY list missed it: the image built clean and the
# node died on first start. Failing the BUILD is the behaviour we want.
# Note: this stage is alpine, so grep is BusyBox and has no --include. Use find.
RUN find . -name '*.go' -type f -exec grep -hoE '"params/[a-z_]+\.json"' {} + \
  | tr -d '"' | sort -u > /params-needed.txt \
 && test -s /params-needed.txt \
 && cat /params-needed.txt

FROM alpine:3.22
RUN apk add --no-cache ca-certificates curl tar zstd
# The base image's CA store is only as current as its last release.
RUN apk upgrade --no-cache ca-certificates ca-certificates-bundle \
 && if [ -f /etc/ssl/certs/ca-certificates.crt.apk-new ]; then mv /etc/ssl/certs/ca-certificates.crt.apk-new /etc/ssl/certs/ca-certificates.crt; fi \
 && ! grep -q MIICTjCCAdOgAwIBAgIKPPYHqWhwDtqLhDAKBggqhkjOPQQDAzBr /etc/ssl/certs/ca-certificates.crt

# go-quai reads VERSION and params/*.json relative to its working directory,
# and writes ./nodelogs there too. Keep the binary's files together in
# /opt/go-quai and send nodelogs to the persistent volume.
WORKDIR /opt/go-quai
COPY --from=builder /src/build/bin/go-quai /usr/local/bin/go-quai
COPY --from=builder /src/VERSION ./VERSION
COPY --from=builder /src/params/*.json ./params/
COPY --from=builder /params-needed.txt /tmp/params-needed.txt
# Fail the build, not the first start, if the binary wants a params file the
# image does not carry.
RUN set -eu; \
    while read -r f; do \
      test -n "$f" || continue; \
      test -f "/opt/go-quai/$f" || { echo "missing required params file: $f" >&2; exit 1; }; \
    done < /tmp/params-needed.txt; \
    rm /tmp/params-needed.txt
RUN ln -s /data/nodelogs /opt/go-quai/nodelogs

COPY docker_entrypoint.sh /usr/local/bin/docker_entrypoint.sh
COPY bootstrap.sh /usr/local/bin/bootstrap.sh
RUN chmod +x /usr/local/bin/docker_entrypoint.sh /usr/local/bin/bootstrap.sh /usr/local/bin/go-quai
