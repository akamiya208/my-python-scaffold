FROM python:3.15-trixie

ENV APP_DIR=/app
WORKDIR ${APP_DIR}

# Requirements are installed
## install fish shell
RUN echo 'deb http://download.opensuse.org/repositories/shells:/fish:/release:/4/Debian_13/ /' | tee /etc/apt/sources.list.d/shells:fish:release:4.list \
    && curl -fsSL https://download.opensuse.org/repositories/shells:fish:release:4/Debian_13/Release.key | gpg --dearmor | tee /etc/apt/trusted.gpg.d/shells_fish_release_4.gpg > /dev/null \
    && apt -y update \
    && apt -y install fish

## install task
RUN curl -1sLf 'https://dl.cloudsmith.io/public/task/task/setup.deb.sh' | bash \
    && apt -y update \
    && apt -y install task

## install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
