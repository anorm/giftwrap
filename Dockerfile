FROM debian:trixie-slim
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
RUN \
    apt update \
    && apt upgrade \
    && apt install -y \
        ca-certificates \
        curl \
        golang-go \
        jq \
        nodejs \
        npm \
        python3 \
        vim \
        ;
RUN go install github.com/mikefarah/yq/v4@latest
COPY entrypoint.sh /opt/giftwrap/
WORKDIR /root/src
ENV EDITOR=vim
ENTRYPOINT ["/opt/giftwrap/entrypoint.sh"]
