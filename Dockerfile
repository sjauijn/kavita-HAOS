ARG BUILD_FROM
FROM ${BUILD_FROM}

ARG KAVITA_RELEASE

RUN \
  apk add --no-cache \
    icu-libs \
    icu-data-full \
    curl \
    jq \
    tar \
    ca-certificates \
    openssl \
    nginx \
  && \
  mkdir -p /app/kavita && \
  if [ -z "${KAVITA_RELEASE}" ]; then \
    KAVITA_RELEASE=$(curl -sX GET "https://api.github.com/repos/Kareadita/Kavita/releases/latest" | jq -r '.tag_name'); \
  fi && \
  curl -o /tmp/kavita.tar.gz -fL \
    "https://github.com/Kareadita/Kavita/releases/download/${KAVITA_RELEASE}/kavita-linux-musl-x64.tar.gz" && \
  tar xf /tmp/kavita.tar.gz -C /app/kavita --strip-components=1 --no-same-owner && \
  chmod +x /app/kavita/Kavita && \
  curl -o /tmp/kepubify -fL \
    "https://github.com/pgaskin/kepubify/releases/download/v5.0.0/kepubify-linux-64bit" && \
  echo "cb77fe364f780feea8de4586600f7160c7516586c21d9a80b1504c6630389069  /tmp/kepubify" | sha256sum -c - && \
  mv /tmp/kepubify /app/kavita/kepubify && \
  chmod +x /app/kavita/kepubify && \
  mkdir -p /defaults && \
  cp /app/kavita/appsettings-init.json /defaults/ && \
  rm -rf /app/kavita/config && \
  rm -rf /tmp/*

COPY run.sh /
RUN chmod a+x /run.sh

LABEL \
    io.hass.type="addon" \
    io.hass.arch="${BUILD_ARCH}" \
    io.hass.version=${BUILD_VERSION}

CMD [ "/run.sh" ]
