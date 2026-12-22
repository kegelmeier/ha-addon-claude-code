ARG BUILD_FROM=ghcr.io/hassio-addons/base:20.0.1

# T3 Code ships its Linux release for glibc only, and gcompat cannot run it.
# Take the glibc runtime from Debian. It goes into the multiarch folder
# (e.g. /usr/lib/x86_64-linux-gnu), which glibc searches and musl ignores,
# plus the loader at its standard path. Musl programs are not affected.
FROM debian:trixie-slim AS glibc
RUN \
    set -eux; \
    multiarch="$(find /usr/lib -maxdepth 1 -type d -name '*-linux-gnu' | head -n 1)"; \
    mkdir -p "/glibc${multiarch}"; \
    for lib in 'ld-linux-*.so.*' libc.so.6 libdl.so.2 libm.so.6 libpthread.so.0 \
        librt.so.1 libutil.so.1 libresolv.so.2 libanl.so.1 libnss_dns.so.2 \
        libnss_files.so.2 libgcc_s.so.1 'libstdc++.so.6*'; do \
        cp -a "${multiarch}"/${lib} "/glibc${multiarch}/"; \
    done; \
    case "$(dpkg --print-architecture)" in \
        amd64) mkdir -p /glibc/lib64 \
            && ln -s "${multiarch}/ld-linux-x86-64.so.2" /glibc/lib64/ld-linux-x86-64.so.2 ;; \
        arm64) mkdir -p /glibc/lib \
            && ln -s "${multiarch}/ld-linux-aarch64.so.1" /glibc/lib/ld-linux-aarch64.so.1 ;; \
        *) echo "Unsupported architecture" >&2; exit 1 ;; \
    esac

# hadolint ignore=DL3006
FROM ${BUILD_FROM}

# Set shell
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Add env
ENV TERM="xterm-256color"

# Copy Python requirements file
COPY requirements.txt /tmp/

# Setup base
ARG BUILD_ARCH=amd64
ARG HA_CLI_VERSION="4.46.0"
ARG CLAUDE_CODE_VERSION="2.1.355"

# hadolint ignore=DL3003,DL3042
RUN \
    sed -i -E 's/[<>=~].*$//' /etc/apk/world \
    && apk upgrade --no-cache \
    && apk add --no-cache --virtual .build-dependencies \
        bsd-compat-headers \
        build-base \
        cmake \
        docker \
        json-c-dev \
        libffi-dev \
        libuv-dev \
        openssl-dev \
        python3-dev \
        zlib-dev \
    \
    && apk add --no-cache \
        ack \
        alsa-plugins-pulse \
        alsa-utils \
        awake \
        bash-completion \
        bind-tools \
        bluez \
        colordiff \
        docker-bash-completion \
        docker-zsh-completion \
        git \
        htop \
        json-c \
        libltdl \
        libstdc++ \
        libuv \
        libxml2-utils \
        mariadb-client \
        mosh \
        mosquitto-clients \
        nano-syntax \
        nano \
        ncurses \
        net-tools \
        nmap \
        nodejs \
        npm \
        openssh \
        openssl \
        procps-ng \
        pwgen \
        pulseaudio-utils \
        py3-pip \
        python3 \
        rsync \
        sqlite \
        sudo \
        tmux \
        ttyd \
        vim \
        wget \
        zip \
        zsh-autosuggestions \
        zsh-syntax-highlighting \
        zsh \
    \
    && git clone --depth 1 \
        https://github.com/robbyrussell/oh-my-zsh.git ~/.oh-my-zsh \
    \
    && curl -L -s -o /usr/bin/ha \
        "https://github.com/home-assistant/cli/releases/download/${HA_CLI_VERSION}/ha_${BUILD_ARCH}" \
    \
    && chmod a+x /usr/bin/ha \
    && ha completion bash > /usr/share/bash-completion/completions/ha \
    \
    && sed -i -e "s#bin/sh#bin/zsh#" /etc/passwd \
    \
    && cp /usr/bin/docker /usr/local/bin/.undocked \
    \
    && pip3 install -r /tmp/requirements.txt \
    \
    && npm install -g "@anthropic-ai/claude-code@${CLAUDE_CODE_VERSION}" \
    && npm cache clean --force \
    \
    && apk del --no-cache --purge .build-dependencies \
    \
    && find /usr \
        \( -type d -a -name test -o -name tests -o -name '__pycache__' \) \
        -o \( -type f -a -name '*.pyc' -o -name '*.pyo' \) \
        -exec rm -rf '{}' + \
    \
    && rm -f -r \
        /root/.cache \
        /root/.cmake \
        /tmp/*

# glibc runtime for T3 Code (see the glibc stage above)
COPY --from=glibc /glibc/ /

# Copy root filesystem
COPY rootfs /

# Ensure right permissions
RUN \
    chmod 0640 /etc/sudo.conf \
    && chmod 0750 /etc/sudoers.d \
    && chmod 0640 /etc/sudoers.d/* \
    && chmod 0660 /var/log/btmp

# Hardenings, https://www.sshaudit.com/hardening_guides.html
RUN \
    awk '$5 >= 3071' /etc/ssh/moduli >/etc/ssh/moduli.safe \
    && [ -s /etc/ssh/moduli.safe ] && mv /etc/ssh/moduli.safe /etc/ssh/moduli || echo "Warning: /etc/ssh/moduli.safe is empty. SSH moduli file not replaced."

# Build arguments
ARG BUILD_ARCH
ARG BUILD_DATE
ARG BUILD_DESCRIPTION
ARG BUILD_NAME
ARG BUILD_REF
ARG BUILD_REPOSITORY
ARG BUILD_VERSION

# Labels
LABEL \
    io.hass.name="${BUILD_NAME}" \
    io.hass.description="${BUILD_DESCRIPTION}" \
    io.hass.arch="${BUILD_ARCH}" \
    io.hass.type="addon" \
    io.hass.version=${BUILD_VERSION} \
    maintainer="Franck Nijhof <opensource@frenck.dev>" \
    org.opencontainers.image.title="${BUILD_NAME}" \
    org.opencontainers.image.description="${BUILD_DESCRIPTION}" \
    org.opencontainers.image.vendor="Home Assistant Community Apps" \
    org.opencontainers.image.authors="Franck Nijhof <opensource@frenck.dev>" \
    org.opencontainers.image.licenses="MIT" \
    org.opencontainers.image.url="https://frenck.dev/home-assistant-apps" \
    org.opencontainers.image.source="https://github.com/${BUILD_REPOSITORY}" \
    org.opencontainers.image.documentation="https://github.com/${BUILD_REPOSITORY}/blob/main/README.md" \
    org.opencontainers.image.created=${BUILD_DATE} \
    org.opencontainers.image.revision=${BUILD_REF} \
    org.opencontainers.image.version=${BUILD_VERSION}
