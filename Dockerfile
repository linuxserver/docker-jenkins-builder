# syntax=docker/dockerfile:1

FROM ghcr.io/linuxserver/baseimage-alpine:3.23

# set version label
ARG BUILD_DATE
ARG VERSION
LABEL build_version="Linuxserver.io version:- ${VERSION} Build-date:- ${BUILD_DATE}"
LABEL maintainer="roxedus, thelamer"

ENV _ANSIBLE_TEMPLAR_SANDBOX_MODE=allow_unsafe_attributes

RUN \
  echo "**** install build packages ****" && \
  YQ_VERSION=v4.53.6 &&\
  wget https://github.com/mikefarah/yq/releases/download/${YQ_VERSION}/yq_linux_amd64 -O /usr/bin/yq &&\
  chmod +x /usr/bin/yq && \
  apk add --no-cache --upgrade \
    ansible && \
  printf "Linuxserver.io version: ${VERSION}\nBuild-date: ${BUILD_DATE}\n" > /build_version && \
  apk del \
    alpine-release

COPY /ansible /app
COPY entrypoint.sh entrypoint.sh

WORKDIR /app

ENTRYPOINT ["catatonit", "--", "/entrypoint.sh"]
