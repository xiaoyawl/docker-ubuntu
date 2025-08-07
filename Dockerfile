ARG UBUNTU_VERSION=22.04
FROM ubuntu:${UBUNTU_VERSION}

# 设置默认shell为bash
SHELL ["/bin/bash", "-c"]

# 更新源并安装常用工具
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bash \
        curl \
        tar \
        gzip \
        xz-utils \
        wget \
        iproute2 \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# 验证工具是否安装
RUN bash --version && \
    curl --version && \
    tar --version && \
    gzip --version && \
    xz --version && \
    wget --version && \
    ip -V

CMD ["bash"]